-- GDPR tooling: privacy notice, retention policy, register of data-subject requests, data export
-- (right of access / portability) and erasure (right to erasure).
--
-- Erasure anonymises instead of deleting the member row: membership fees are kept for the accounting
-- retention period, linked to an anonymous member number. Personal data is removed from every table,
-- including the snapshots in audit_log, which keeps only who changed what and when.

-- ---------------------------------------------------------------------------------------------------
-- Settings
-- ---------------------------------------------------------------------------------------------------
alter table public.instance_settings
  -- Privacy notice per locale: {"en": "...", "es": "...", "ca-valencia": "..."}; shown at /privacy.
  add column privacy_policy jsonb not null default '{}',
  -- Version stamped on members when they accept the privacy notice.
  add column privacy_policy_version text not null default 'v1',
  -- Contacts that never became members are erased this many months after their last update (null = never).
  add column retention_contact_months integer default 24 check (retention_contact_months > 0),
  -- Members who left are anonymised this many years after leaving (null = never).
  add column retention_member_years integer default 6 check (retention_member_years > 0);

grant select (privacy_policy, privacy_policy_version) on public.instance_settings to anon;
grant select (privacy_policy, privacy_policy_version, retention_contact_months, retention_member_years)
  on public.instance_settings to authenticated;

alter table public.members add column erased_at timestamptz;

create index audit_log_record_idx on public.audit_log (table_name, record_id);
create index audit_log_changed_at_idx on public.audit_log (changed_at desc);

-- ---------------------------------------------------------------------------------------------------
-- Register of data-subject requests (art. 12: answer within one month)
-- ---------------------------------------------------------------------------------------------------
create type public.gdpr_request_kind as enum (
  'access', 'rectification', 'erasure', 'restriction', 'portability', 'objection');
create type public.gdpr_request_status as enum ('open', 'completed', 'rejected');

create table public.gdpr_requests (
  id uuid primary key default gen_random_uuid(),
  request_number integer generated always as identity unique,
  kind public.gdpr_request_kind not null,
  status public.gdpr_request_status not null default 'open',
  received_on date not null default current_date,
  due_on date generated always as (received_on + 30) stored,
  completed_on date,
  member_id uuid references public.members (id) on delete set null,
  contact_id uuid references public.contacts (id) on delete set null,
  -- How the person was identified, without personal data once the request is closed (e.g. "Member no. 12").
  subject_reference text not null,
  channel public.channel,
  notes text,
  handled_by uuid default auth.uid() references auth.users (id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  updated_by uuid references auth.users (id) on delete set null
);
alter table public.gdpr_requests enable row level security;
create policy "restricted manage gdpr requests" on public.gdpr_requests
  for all to authenticated using (public.has_role('restricted')) with check (public.has_role('restricted'));
create trigger set_updated_fields before update on public.gdpr_requests
  for each row execute function public.set_updated_fields();
create trigger audit after insert or update or delete on public.gdpr_requests
  for each row execute function public.audit_trigger();

-- ---------------------------------------------------------------------------------------------------
-- Export (right of access / portability). Restricted and above: it includes confidential data.
-- ---------------------------------------------------------------------------------------------------
create function public.export_member_data(p_member_id uuid)
returns jsonb
language plpgsql
stable
security invoker
set search_path = ''
as $$
declare
  result jsonb;
begin
  if not public.has_role('restricted') then
    raise exception 'Only users with restricted access can export personal data' using errcode = '42501';
  end if;

  select jsonb_build_object(
    'exported_at', now(),
    'member', to_jsonb(m) - 'created_by' - 'updated_by',
    'confidential', (select to_jsonb(mp) from public.member_private mp where mp.member_id = m.id),
    'family', coalesce((select jsonb_agg(jsonb_build_object('relationship', f.relationship, 'birth_year', f.birth_year))
      from public.family_members f where f.member_id = m.id), '[]'),
    'special_zones', coalesce((select jsonb_agg(z.name) from public.member_special_zones mz
      join public.special_zones z on z.id = mz.special_zone_id where mz.member_id = m.id), '[]'),
    'membership_fees', coalesce((select jsonb_agg(jsonb_build_object(
        'paid_on', f.paid_on, 'amount', f.amount, 'payment_method', f.payment_method,
        'period_start', f.period_start, 'period_end', f.period_end, 'notes', f.notes) order by f.paid_on)
      from public.membership_fees f where f.member_id = m.id), '[]'),
    'member_cards', coalesce((select jsonb_agg(jsonb_build_object(
        'issued_on', c.issued_on, 'expires_on', c.expires_on, 'status', c.status))
      from public.member_cards c where c.member_id = m.id), '[]'),
    'assistance_records', coalesce((select jsonb_agg(jsonb_build_object(
        'occurred_on', r.occurred_on, 'channels', r.channels,
        'info_membership', r.info_membership, 'info_social_action', r.info_social_action,
        'info_activities', r.info_activities, 'title_information', r.title_information,
        'title_processing', r.title_processing,
        'procedures', rp.procedures, 'confidential_notes', rp.confidential_notes,
        'tags', (select jsonb_agg(t.name) from public.assistance_record_tags art
          join public.tags t on t.id = art.tag_id where art.record_id = r.id),
        'referrals', (select jsonb_agg(b.name) from public.assistance_record_referrals arr
          join public.referral_bodies b on b.id = arr.referral_body_id where arr.record_id = r.id)
      ) order by r.occurred_on)
      from public.assistance_records r
      left join public.assistance_record_private rp on rp.record_id = r.id
      where r.member_id = m.id), '[]'),
    'contacts', coalesce((select jsonb_agg(jsonb_build_object(
        'contacted_on', c.contacted_on, 'full_name', c.full_name, 'email', c.email, 'phone', c.phone,
        'entry_channel', c.entry_channel, 'message', cp.message, 'gdpr_consent_at', c.gdpr_consent_at))
      from public.contacts c left join public.contact_private cp on cp.contact_id = c.id
      where c.member_id = m.id), '[]'),
    'emails', coalesce((select jsonb_agg(jsonb_build_object(
        'kind', e.kind, 'recipient', e.recipient, 'subject', e.subject, 'status', e.status, 'sent_at', e.sent_at)
        order by e.sent_at)
      from public.email_log e where e.member_id = m.id), '[]')
  )
  into result
  from public.members m
  where m.id = p_member_id;

  if result is null then
    raise exception 'Member not found';
  end if;
  return result;
end;
$$;

create function public.export_contact_data(p_contact_id uuid)
returns jsonb
language plpgsql
stable
security invoker
set search_path = ''
as $$
declare
  result jsonb;
begin
  if not public.has_role('restricted') then
    raise exception 'Only users with restricted access can export personal data' using errcode = '42501';
  end if;

  select jsonb_build_object(
    'exported_at', now(),
    'contact', to_jsonb(c) - 'created_by' - 'updated_by' - 'handled_by',
    'message', cp.message,
    'assistance_records', coalesce((select jsonb_agg(jsonb_build_object(
        'occurred_on', r.occurred_on, 'channels', r.channels, 'procedures', rp.procedures) order by r.occurred_on)
      from public.assistance_records r
      left join public.assistance_record_private rp on rp.record_id = r.id
      where r.contact_id = c.id), '[]')
  )
  into result
  from public.contacts c
  left join public.contact_private cp on cp.contact_id = c.id
  where c.id = p_contact_id;

  if result is null then
    raise exception 'Contact not found';
  end if;
  return result;
end;
$$;

revoke all on function public.export_member_data(uuid) from public, anon;
revoke all on function public.export_contact_data(uuid) from public, anon;
grant execute on function public.export_member_data(uuid) to authenticated;
grant execute on function public.export_contact_data(uuid) to authenticated;

-- ---------------------------------------------------------------------------------------------------
-- Erasure (administrators only; irreversible)
-- ---------------------------------------------------------------------------------------------------

-- Removes the personal data kept in audit snapshots for the given records.
create function public.redact_audit_log(p_record_ids text[])
returns void
language sql
security definer
set search_path = ''
as $$
  update public.audit_log
  set old_data = case when old_data is null then null else '{"redacted": true}'::jsonb end,
      new_data = case when new_data is null then null else '{"redacted": true}'::jsonb end
  where record_id = any (p_record_ids)
    and (old_data is distinct from '{"redacted": true}'::jsonb or new_data is distinct from '{"redacted": true}'::jsonb);
$$;
revoke all on function public.redact_audit_log(text[]) from public, anon, authenticated;

-- Returns the storage paths of the receipts that the caller must delete from the "receipts" bucket
-- (storage objects cannot be deleted from SQL).
create function public.erase_member(p_member_id uuid, p_request_id uuid default null)
returns text[]
language plpgsql
security definer
set search_path = ''
as $$
declare
  m public.members;
  ids text[];
  receipts text[];
begin
  if not public.has_role('admin') then
    raise exception 'Only administrators can erase personal data' using errcode = '42501';
  end if;
  select * into m from public.members where id = p_member_id for update;
  if m.id is null then
    raise exception 'Member not found';
  end if;
  if m.erased_at is not null then
    return '{}';
  end if;

  ids := array[m.id::text]
    || coalesce((select array_agg(id::text) from public.family_members where member_id = m.id), '{}')
    || coalesce((select array_agg(id::text) from public.membership_fees where member_id = m.id), '{}')
    || coalesce((select array_agg(id::text) from public.member_cards where member_id = m.id), '{}')
    || coalesce((select array_agg(id::text) from public.assistance_records where member_id = m.id), '{}')
    || coalesce((select array_agg(id::text) from public.contacts where member_id = m.id), '{}');
  receipts := coalesce(
    (select array_agg(receipt_path) from public.membership_fees where member_id = m.id and receipt_path is not null), '{}');

  delete from public.member_private where member_id = m.id;
  delete from public.family_members where member_id = m.id;
  delete from public.member_special_zones where member_id = m.id;
  delete from public.member_cards where member_id = m.id;
  delete from public.email_log where member_id = m.id;
  delete from public.member_duplicate_dismissals where member_a = m.id or member_b = m.id;
  -- Contacts of this person are deleted; their assistance records stay linked to the anonymous member.
  update public.assistance_records set contact_id = null where member_id = m.id;
  delete from public.contacts where member_id = m.id;
  -- Assistance records keep only statistical data (date, channels, topics, tags).
  delete from public.assistance_record_private
  where record_id in (select id from public.assistance_records where member_id = m.id);
  update public.assistance_records set person_name = null where member_id = m.id;
  -- Fees are kept for accounting, without receipts or free-text notes.
  update public.membership_fees set receipt_path = null, notes = null where member_id = m.id;
  update public.members set possible_duplicate_of = null where possible_duplicate_of = m.id;

  update public.members set
    first_name = '—',
    last_name = '—',
    email = null,
    phone = null,
    postal_code = null,
    municipality = null,
    origin = null,
    contact_id = null,
    issue_reason = null,
    possible_duplicate_of = null,
    in_broadcast_groups = false,
    communications_consent = false,
    gdpr_consent_at = null,
    gdpr_consent_version = null,
    status = 'left',
    left_on = coalesce(m.left_on, current_date),
    leave_reason = 'GDPR erasure',
    erased_at = now()
  where id = m.id;

  if p_request_id is not null then
    update public.gdpr_requests
    set status = 'completed', completed_on = current_date, member_id = m.id, contact_id = null,
        subject_reference = 'Member no. ' || m.member_number
    where id = p_request_id;
  end if;

  -- Last, so that the snapshots written by the statements above are redacted too.
  perform public.redact_audit_log(ids);
  return receipts;
end;
$$;

create function public.erase_contact(p_contact_id uuid, p_request_id uuid default null)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  c public.contacts;
  ids text[];
begin
  if not public.has_role('admin') then
    raise exception 'Only administrators can erase personal data' using errcode = '42501';
  end if;
  select * into c from public.contacts where id = p_contact_id for update;
  if c.id is null then
    raise exception 'Contact not found';
  end if;
  if c.member_id is not null then
    raise exception 'This contact became a member: erase the member instead';
  end if;

  ids := array[c.id::text]
    || coalesce((select array_agg(id::text) from public.assistance_records where contact_id = c.id), '{}');

  delete from public.assistance_record_private
  where record_id in (select id from public.assistance_records where contact_id = c.id);
  -- Assistance records keep only statistical data; the check constraint needs a subject reference.
  update public.assistance_records set contact_id = null, person_name = '—' where contact_id = c.id;
  delete from public.contacts where id = c.id;

  if p_request_id is not null then
    update public.gdpr_requests
    set status = 'completed', completed_on = current_date, contact_id = null,
        subject_reference = 'Contact no. ' || c.contact_number
    where id = p_request_id;
  end if;

  perform public.redact_audit_log(ids);
end;
$$;

revoke all on function public.erase_member(uuid, uuid) from public, anon;
revoke all on function public.erase_contact(uuid, uuid) from public, anon;
grant execute on function public.erase_member(uuid, uuid) to authenticated;
grant execute on function public.erase_contact(uuid, uuid) to authenticated;

-- ---------------------------------------------------------------------------------------------------
-- Retention policy
-- ---------------------------------------------------------------------------------------------------
create function public.retention_candidates()
returns table (kind text, id uuid, number integer, label text, since date)
language sql
stable
security invoker
set search_path = ''
as $$
  select 'contact', c.id, c.contact_number, c.full_name, greatest(c.contacted_on, c.updated_at::date)
  from public.contacts c
  cross join public.instance_settings s
  where s.retention_contact_months is not null
    and c.member_id is null
    and greatest(c.contacted_on, c.updated_at::date) < current_date - make_interval(months => s.retention_contact_months)
  union all
  select 'member', m.id, m.member_number, m.first_name || ' ' || m.last_name, m.left_on
  from public.members m
  cross join public.instance_settings s
  where s.retention_member_years is not null
    and m.status = 'left'
    and m.erased_at is null
    and m.left_on < current_date - make_interval(years => s.retention_member_years)
  order by 5;
$$;
revoke all on function public.retention_candidates() from public, anon;
grant execute on function public.retention_candidates() to authenticated;

-- Applies the policy in one transaction. Returns the counts and the receipt paths to delete from storage.
create function public.apply_retention_policy()
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  cand record;
  contacts integer := 0;
  members integer := 0;
  receipts text[] := '{}';
begin
  if not public.has_role('admin') then
    raise exception 'Only administrators can apply the retention policy' using errcode = '42501';
  end if;
  for cand in select * from public.retention_candidates() loop
    if cand.kind = 'contact' then
      perform public.erase_contact(cand.id);
      contacts := contacts + 1;
    else
      receipts := receipts || public.erase_member(cand.id);
      members := members + 1;
    end if;
  end loop;
  return jsonb_build_object('contacts', contacts, 'members', members, 'receipt_paths', to_jsonb(receipts));
end;
$$;
revoke all on function public.apply_retention_policy() from public, anon;
grant execute on function public.apply_retention_policy() to authenticated;
