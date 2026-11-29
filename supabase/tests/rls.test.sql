-- RLS tests for the access model. Run with `npm run test:db` (requires the local stack and the demo seed).
begin;
create extension if not exists pgtap with schema extensions;
select plan(64);

create or replace function pg_temp.login_as(p_email text) returns void language plpgsql as $$
begin
  perform set_config('request.jwt.claims',
    json_build_object('sub', (select id from auth.users where email = p_email), 'role', 'authenticated')::text, true);
  set local role authenticated;
end;
$$;

-- Anonymous visitors only see the public identity of the association.
set local role anon;
select lives_ok($$select short_name, legal_name, logo_path from public.instance_settings$$, 'anon: reads public association identity');
select throws_ok($$select bank_details from public.instance_settings$$, '42501', null, 'anon: cannot read bank details');
reset role;

-- Pending users see nothing.
select pg_temp.login_as('pending@demo.example');
select is((select count(*) from public.members), 0::bigint, 'pending: cannot read members');
select is((select count(*) from public.contacts), 0::bigint, 'pending: cannot read contacts');
select is((select count(*) from public.profiles), 1::bigint, 'pending: sees only its own profile');
select throws_ok(
  $$update public.profiles set role = 'admin' where email = 'pending@demo.example'$$,
  '42501', null, 'pending: cannot promote itself');
select is_empty($$select * from public.get_instance_settings()$$, 'pending: cannot read bank details');
select throws_ok($$select public.report_assistance('2000-01-01', '2100-01-01')$$, '42501', null, 'pending: cannot run reports');
reset role;

-- General users: operational data yes, private data and sensitive records no.
select pg_temp.login_as('general@demo.example');
select ok((select count(*) from public.members) > 0, 'general: reads members');
select is((select count(*) from public.member_private), 0::bigint, 'general: cannot read member_private');
select is((select count(*) from public.contact_private), 0::bigint, 'general: cannot read contact_private');
select is((select count(*) from public.assistance_record_private), 0::bigint, 'general: cannot read assistance_record_private');
select is(
  (select count(*) from public.assistance_records r where exists (
    select 1 from public.assistance_record_tags art join public.tags t on t.id = art.tag_id
    where art.record_id = r.id and t.is_sensitive)),
  0::bigint, 'general: cannot see records with sensitive tags');
select is((select count(*) from public.audit_log), 0::bigint, 'general: cannot read audit log');
select ok(
  (public.report_assistance('2000-01-01', '2100-01-01') ->> 'total')::bigint
    > (select count(*) from public.assistance_records),
  'general: report totals include confidential records the user cannot open');
select ok(
  not (public.report_assistance('2000-01-01', '2100-01-01')::text ilike '%person_name%'),
  'reports never include names');
select isnt_empty($$select bank_details from public.get_instance_settings()$$, 'general: reads bank details');
select is_empty($$update public.instance_settings set bank_details = 'x' returning id$$, 'general: cannot change association details');
select throws_ok(
  $$insert into public.tags (code, name) values ('ZZ', '{"en": "x"}')$$,
  '42501', null, 'general: cannot create tags');
select is_empty(
  $$update public.tags set is_sensitive = false returning id$$, 'general: cannot modify tags');
select throws_ok(
  $$insert into public.regions (code, name) values ('zz', '{"en": "x"}')$$,
  '42501', null, 'general: cannot create regions');
select is_empty(
  $$update public.referral_bodies set is_active = false returning id$$, 'general: cannot modify referral bodies');
reset role;

-- Restricted users: everything except administration.
select pg_temp.login_as('restricted@demo.example');
select ok((select count(*) from public.member_private) > 0, 'restricted: reads member_private');
select ok(
  (select count(*) from public.assistance_records r where public.assistance_record_is_sensitive(r.id)) > 0,
  'restricted: sees records with sensitive tags');
select is((select count(*) from public.profiles), 1::bigint, 'restricted: sees only its own profile');
reset role;

-- Admins manage users.
select pg_temp.login_as('admin@demo.example');
select ok((select count(*) from public.profiles) >= 4, 'admin: reads all profiles');
select lives_ok(
  $$insert into public.tags (code, name) values ('ZZ', '{"en": "Test"}')$$, 'admin: can create tags');
select lives_ok(
  $$insert into public.special_zones (code, name) values ('zz', '{"en": "Test"}')$$, 'admin: can create special zones');
reset role;

-- ---------------------------------------------------------------------------------------------------
-- Fees and the accounting permission
-- ---------------------------------------------------------------------------------------------------
create temp table t_ids as
select
  (select id from public.members where status = 'pending_payment' and erased_at is null order by member_number limit 1) as pending_member,
  (select id from public.members where status = 'active' order by member_number limit 1) as active_member,
  (select id from public.membership_fees order by paid_on limit 1) as some_fee;
grant select on t_ids to authenticated;

select pg_temp.login_as('general@demo.example');
select ok((select count(*) from public.membership_fees) > 0, 'general: reads fees');
select ok((select count(*) from public.member_fee_overview) > 0, 'general: reads the fee overview');
select is(public.can_manage_accounting(), false, 'general: has no accounting permission');
select throws_ok(
  $$insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
    select pending_member, current_date, 25, 'cash', current_date, current_date + 365 from t_ids$$,
  '42501', null, 'general: cannot record payments');
select is_empty($$update public.membership_fees set amount = 0 where id = (select some_fee from t_ids) returning id$$,
  'general: cannot change payments');
select is_empty($$delete from public.membership_fees where id = (select some_fee from t_ids) returning id$$,
  'general: cannot delete payments');
select throws_ok($$update public.members set status = 'exempt' where id = (select pending_member from t_ids)$$,
  '42501', null, 'general: cannot grant fee exemptions');
select lives_ok($$update public.members set status = 'issue' where id = (select pending_member from t_ids)$$,
  'general: can still flag incidents');
select throws_ok($$update public.profiles set can_manage_accounting = true where id = auth.uid()$$,
  '42501', null, 'general: cannot grant itself the accounting permission');
reset role;
update public.members set status = 'pending_payment' where id = (select pending_member from t_ids);

select pg_temp.login_as('accounting@demo.example');
select is(public.can_manage_accounting(), true, 'accounting: has the accounting permission');
select lives_ok(
  $$insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
    select pending_member, current_date, 25, 'cash', current_date, current_date + 365 from t_ids$$,
  'accounting: records payments');
select is((select status::text from public.members where id = (select pending_member from t_ids)), 'active',
  'a current payment makes the member active');
select lives_ok($$delete from public.membership_fees where member_id = (select pending_member from t_ids)$$,
  'accounting: deletes payments');
select is((select status::text from public.members where id = (select pending_member from t_ids)), 'pending_payment',
  'without a current payment the member goes back to pending payment');
select lives_ok($$update public.members set status = 'exempt' where id = (select pending_member from t_ids)$$,
  'accounting: grants fee exemptions');
reset role;

select pg_temp.login_as('admin@demo.example');
select is(public.can_manage_accounting(), true, 'admin: always has the accounting permission');
select throws_ok($$update public.instance_flags set receipt_uploads_enabled = true$$,
  '42501', null, 'admin: cannot change instance flags through the API');
reset role;

select is(public.receipt_uploads_enabled(), false, 'the demo seed disables receipt uploads');
select pg_temp.login_as('accounting@demo.example');
select throws_ok($$insert into storage.objects (bucket_id, name) values ('receipts', 'x/receipt.pdf')$$,
  '42501', null, 'accounting: cannot upload receipts when uploads are disabled');
reset role;

-- ---------------------------------------------------------------------------------------------------
-- Duplicates
-- ---------------------------------------------------------------------------------------------------
select pg_temp.login_as('general@demo.example');
select ok(
  exists (select 1 from public.find_duplicates('Lucia Navarro', 'LUCIA.NAVARRO.GIL@example.org', null)
          where kind = 'member' and 'email' = any (reasons)),
  'find_duplicates matches e-mails case-insensitively');
select ok(
  exists (select 1 from public.find_duplicates('Maria Jose Garcia Lopez') where 'name' = any (reasons)),
  'find_duplicates matches names ignoring accents');
select ok((select count(*) from public.member_duplicate_candidates()) >= 3, 'duplicate candidates are listed');
select throws_ok(
  $$select public.merge_members(
      (select member_a from public.member_duplicate_candidates() limit 1),
      (select member_b from public.member_duplicate_candidates() limit 1))$$,
  '42501', null, 'general: cannot merge members');
reset role;

select pg_temp.login_as('restricted@demo.example');
create temp table t_pair as
select c.member_a, c.member_b,
  (select count(*) from public.membership_fees where member_id in (c.member_a, c.member_b)) as fees
from public.member_duplicate_candidates() c where 'flagged' = any (c.reasons) limit 1;
select lives_ok($$select public.merge_members((select member_a from t_pair), (select member_b from t_pair))$$,
  'restricted: merges duplicates');
select is((select count(*) from public.members where id = (select member_b from t_pair)), 0::bigint,
  'the merged duplicate is removed');
select is((select count(*) from public.membership_fees where member_id = (select member_a from t_pair)),
  (select fees from t_pair), 'payments of the duplicate move to the kept member');
reset role;

-- ---------------------------------------------------------------------------------------------------
-- GDPR
-- ---------------------------------------------------------------------------------------------------
select pg_temp.login_as('general@demo.example');
select throws_ok($$select public.export_member_data((select active_member from t_ids))$$,
  '42501', null, 'general: cannot export personal data');
reset role;

select pg_temp.login_as('restricted@demo.example');
select ok(public.export_member_data((select active_member from t_ids)) ? 'confidential', 'restricted: exports member data');
select throws_ok($$select public.erase_member((select active_member from t_ids))$$,
  '42501', null, 'restricted: cannot erase personal data');
reset role;

select pg_temp.login_as('admin@demo.example');
select lives_ok($$select public.erase_member((select active_member from t_ids))$$, 'admin: erases a member');
reset role;
select ok(
  (select email is null and first_name = '—' and erased_at is not null from public.members
   where id = (select active_member from t_ids)),
  'erasure anonymises the member');
select ok((select count(*) from public.membership_fees where member_id = (select active_member from t_ids)) > 0,
  'erasure keeps the payments for accounting');
select is(
  (select count(*) from public.audit_log
   where record_id = (select active_member::text from t_ids)
     and (old_data is distinct from '{"redacted": true}'::jsonb and old_data is not null
       or new_data is distinct from '{"redacted": true}'::jsonb and new_data is not null)),
  0::bigint, 'erasure removes personal data from the audit log');

select pg_temp.login_as('admin@demo.example');
select ok((select count(*) from public.retention_candidates()) > 0, 'retention candidates are listed');
select lives_ok($$select public.apply_retention_policy()$$, 'admin: applies the retention policy');
select is((select count(*) from public.retention_candidates()), 0::bigint, 'nothing is left past the retention period');
reset role;

select * from finish();
rollback;
