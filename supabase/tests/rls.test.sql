-- RLS tests for the access model. Run with `npm run test:db` (requires the local stack and the demo seed).
begin;
create extension if not exists pgtap with schema extensions;
select plan(28);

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

select * from finish();
rollback;
