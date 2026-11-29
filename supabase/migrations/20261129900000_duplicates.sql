-- Duplicate detection and merging.
--
-- Data is often collected over several calls and without an ID document, so the same family can be
-- registered twice. Matching uses, from strongest to weakest: ID document, e-mail, phone and a fuzzy
-- (trigram, accent-insensitive) comparison of the full name.
--
-- All search functions are SECURITY INVOKER: RLS still applies, so ID document matches are only
-- found for users who may read member_private (restricted and above).

create extension if not exists unaccent with schema extensions;

create function public.normalize_phone(p text)
returns text
language sql
immutable
set search_path = ''
as $$
  select nullif(
    regexp_replace(regexp_replace(coalesce(p, ''), '\D', '', 'g'), '^(00)?34(\d{9})$', '\2'),
    '');
$$;

create function public.normalize_name(p text)
returns text
language sql
stable
set search_path = ''
as $$
  select nullif(lower(trim(regexp_replace(extensions.unaccent(coalesce(p, '')), '\s+', ' ', 'g'))), '');
$$;

create function public.normalize_document(p text)
returns text
language sql
immutable
set search_path = ''
as $$
  select nullif(upper(regexp_replace(coalesce(p, ''), '[^0-9A-Za-z]', '', 'g')), '');
$$;

create index members_email_lower_idx on public.members (lower(email));
create index members_phone_norm_idx on public.members (public.normalize_phone(phone));
create index contacts_email_lower_idx on public.contacts (lower(email));
create index contacts_phone_norm_idx on public.contacts (public.normalize_phone(phone));

-- Pairs that a user has reviewed and confirmed are different people.
create table public.member_duplicate_dismissals (
  member_a uuid not null references public.members (id) on delete cascade,
  member_b uuid not null references public.members (id) on delete cascade,
  dismissed_by uuid default auth.uid() references auth.users (id) on delete set null,
  dismissed_at timestamptz not null default now(),
  primary key (member_a, member_b),
  check (member_a < member_b)
);
alter table public.member_duplicate_dismissals enable row level security;
create policy "staff full access" on public.member_duplicate_dismissals
  for all to authenticated using (public.has_role('general')) with check (public.has_role('general'));
create trigger audit after insert or update or delete on public.member_duplicate_dismissals
  for each row execute function public.audit_trigger();

-- ---------------------------------------------------------------------------------------------------
-- Live check while typing (member and contact forms)
-- ---------------------------------------------------------------------------------------------------
create function public.find_duplicates(
  p_name text,
  p_email text default null,
  p_phone text default null,
  p_document text default null,
  p_exclude_member uuid default null,
  p_exclude_contact uuid default null
)
returns table (
  kind text,
  id uuid,
  number integer,
  full_name text,
  email text,
  phone text,
  status text,
  reasons text[],
  score real
)
language sql
stable
security invoker
set search_path = ''
as $$
  with input as (
    select
      public.normalize_name(p_name) as name,
      lower(nullif(trim(p_email), '')) as email,
      public.normalize_phone(p_phone) as phone,
      public.normalize_document(p_document) as document
  ),
  member_matches as (
    select
      'member'::text as kind, m.id, m.member_number as number,
      m.first_name || ' ' || m.last_name as full_name, m.email, m.phone, m.status::text as status,
      array_remove(array[
        case when i.document is not null and public.normalize_document(mp.document_number) = i.document then 'document' end,
        case when i.email is not null and lower(m.email) = i.email then 'email' end,
        case when i.phone is not null and public.normalize_phone(m.phone) = i.phone then 'phone' end,
        case when i.name is not null
          and extensions.similarity(public.normalize_name(m.first_name || ' ' || m.last_name), i.name) >= 0.5 then 'name' end
      ], null) as reasons,
      case when i.name is null then 0
        else extensions.similarity(public.normalize_name(m.first_name || ' ' || m.last_name), i.name) end as name_score
    from public.members m
    cross join input i
    left join public.member_private mp on mp.member_id = m.id
    where m.id is distinct from p_exclude_member
      and m.erased_at is null
  ),
  contact_matches as (
    select
      'contact'::text, c.id, c.contact_number, c.full_name, c.email, c.phone, c.status::text,
      array_remove(array[
        case when i.email is not null and lower(c.email) = i.email then 'email' end,
        case when i.phone is not null and public.normalize_phone(c.phone) = i.phone then 'phone' end,
        case when i.name is not null
          and extensions.similarity(public.normalize_name(c.full_name), i.name) >= 0.5 then 'name' end
      ], null),
      case when i.name is null then 0 else extensions.similarity(public.normalize_name(c.full_name), i.name) end
    from public.contacts c
    cross join input i
    where c.id is distinct from p_exclude_contact
      -- A converted contact is represented by its member.
      and c.member_id is null
      and (p_exclude_member is null or c.member_id is distinct from p_exclude_member)
  ),
  all_matches as (
    select * from member_matches
    union all
    select * from contact_matches
  )
  select kind, id, number, full_name, email, phone, status, reasons,
    (case when 'document' = any (reasons) then 4 else 0 end
      + case when 'email' = any (reasons) then 2 else 0 end
      + case when 'phone' = any (reasons) then 2 else 0 end
      + name_score)::real as score
  from all_matches
  where cardinality(reasons) > 0
  order by score desc
  limit 5;
$$;
revoke all on function public.find_duplicates(text, text, text, text, uuid, uuid) from public, anon;
grant execute on function public.find_duplicates(text, text, text, text, uuid, uuid) to authenticated;

-- ---------------------------------------------------------------------------------------------------
-- Review: candidate pairs among existing members
-- ---------------------------------------------------------------------------------------------------
create function public.member_duplicate_candidates()
returns table (
  member_a uuid,
  member_b uuid,
  reasons text[],
  score real
)
language sql
stable
security invoker
set search_path = ''
as $$
  with m as (
    select mm.id, public.normalize_name(mm.first_name || ' ' || mm.last_name) as name, lower(mm.email) as email,
      public.normalize_phone(mm.phone) as phone, public.normalize_document(mp.document_number) as document,
      mm.possible_duplicate_of
    from public.members mm
    left join public.member_private mp on mp.member_id = mm.id
    where mm.erased_at is null
  ),
  pairs as (
    select least(a.id, b.id) as member_a, greatest(a.id, b.id) as member_b,
      array_remove(array[
        case when a.possible_duplicate_of = b.id or b.possible_duplicate_of = a.id then 'flagged' end,
        case when a.document is not null and a.document = b.document then 'document' end,
        case when a.email is not null and a.email = b.email then 'email' end,
        case when a.phone is not null and a.phone = b.phone then 'phone' end,
        case when extensions.similarity(a.name, b.name) >= 0.6 then 'name' end
      ], null) as reasons,
      extensions.similarity(a.name, b.name) as name_score
    from m a
    join m b on a.id < b.id
      and (
        a.possible_duplicate_of = b.id or b.possible_duplicate_of = a.id
        or (a.document is not null and a.document = b.document)
        or (a.email is not null and a.email = b.email)
        or (a.phone is not null and a.phone = b.phone)
        or extensions.similarity(a.name, b.name) >= 0.6
      )
  )
  select p.member_a, p.member_b, p.reasons,
    (case when 'flagged' = any (p.reasons) then 5 else 0 end
      + case when 'document' = any (p.reasons) then 4 else 0 end
      + case when 'email' = any (p.reasons) then 2 else 0 end
      + case when 'phone' = any (p.reasons) then 2 else 0 end
      + p.name_score)::real
  from pairs p
  where not exists (
    select 1 from public.member_duplicate_dismissals d where d.member_a = p.member_a and d.member_b = p.member_b
  )
  order by 4 desc;
$$;
revoke all on function public.member_duplicate_candidates() from public, anon;
grant execute on function public.member_duplicate_candidates() to authenticated;

-- ---------------------------------------------------------------------------------------------------
-- Merge: everything from p_remove moves to p_keep, then p_remove is deleted.
-- Empty fields of the kept member are filled in from the removed one. Restricted and above only,
-- because the confidential data of both records is combined.
-- ---------------------------------------------------------------------------------------------------
create function public.merge_members(p_keep uuid, p_remove uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  keep_row public.members;
  remove_row public.members;
  remove_private public.member_private;
begin
  if not public.has_role('restricted') then
    raise exception 'Only users with restricted access can merge members' using errcode = '42501';
  end if;
  if p_keep = p_remove then
    raise exception 'Cannot merge a member with itself';
  end if;

  select * into keep_row from public.members where id = p_keep for update;
  select * into remove_row from public.members where id = p_remove for update;
  if keep_row.id is null or remove_row.id is null then
    raise exception 'Member not found';
  end if;

  -- Main data: fill the gaps.
  update public.members set
    joined_on = least(keep_row.joined_on, remove_row.joined_on),
    email = coalesce(keep_row.email, remove_row.email),
    phone = coalesce(keep_row.phone, remove_row.phone),
    postal_code = coalesce(keep_row.postal_code, remove_row.postal_code),
    municipality = coalesce(keep_row.municipality, remove_row.municipality),
    region_id = coalesce(keep_row.region_id, remove_row.region_id),
    origin = coalesce(keep_row.origin, remove_row.origin),
    contact_id = coalesce(keep_row.contact_id, remove_row.contact_id),
    welcome_email_sent_on = coalesce(keep_row.welcome_email_sent_on, remove_row.welcome_email_sent_on),
    in_broadcast_groups = keep_row.in_broadcast_groups or remove_row.in_broadcast_groups,
    gdpr_consent_at = coalesce(keep_row.gdpr_consent_at, remove_row.gdpr_consent_at),
    gdpr_consent_version = coalesce(keep_row.gdpr_consent_version, remove_row.gdpr_consent_version),
    possible_duplicate_of = null,
    status = case
      when keep_row.status = 'issue' and keep_row.possible_duplicate_of = p_remove then 'pending_payment'
      else keep_row.status
    end,
    issue_reason = case
      when keep_row.status = 'issue' and keep_row.possible_duplicate_of = p_remove then null
      else keep_row.issue_reason
    end
  where id = p_keep;

  -- Confidential data: fill the gaps, keep both sets of notes.
  select * into remove_private from public.member_private where member_id = p_remove;
  if remove_private.member_id is not null then
    delete from public.member_private where member_id = p_remove;
    insert into public.member_private as mp (
      member_id, document_type, document_number, address, fee_exempt, fee_exemption_reason,
      single_parent_title_number, single_parent_title_category, family_has_care_needs, notes)
    values (
      p_keep, remove_private.document_type, remove_private.document_number, remove_private.address,
      remove_private.fee_exempt, remove_private.fee_exemption_reason, remove_private.single_parent_title_number,
      remove_private.single_parent_title_category, remove_private.family_has_care_needs, remove_private.notes)
    on conflict (member_id) do update set
      document_type = coalesce(mp.document_type, excluded.document_type),
      document_number = coalesce(mp.document_number, excluded.document_number),
      address = coalesce(mp.address, excluded.address),
      fee_exempt = mp.fee_exempt or excluded.fee_exempt,
      fee_exemption_reason = coalesce(mp.fee_exemption_reason, excluded.fee_exemption_reason),
      single_parent_title_number = coalesce(mp.single_parent_title_number, excluded.single_parent_title_number),
      single_parent_title_category = coalesce(mp.single_parent_title_category, excluded.single_parent_title_category),
      family_has_care_needs = mp.family_has_care_needs or excluded.family_has_care_needs,
      notes = nullif(concat_ws(E'\n\n', mp.notes, excluded.notes), '');
  end if;

  -- Family members: skip children already registered (same relationship and birth year).
  update public.family_members f set member_id = p_keep
  where f.member_id = p_remove
    and not exists (
      select 1 from public.family_members k
      where k.member_id = p_keep and k.relationship = f.relationship and k.birth_year = f.birth_year);

  insert into public.member_special_zones (member_id, special_zone_id)
  select p_keep, special_zone_id from public.member_special_zones where member_id = p_remove
  on conflict do nothing;

  update public.membership_fees set member_id = p_keep where member_id = p_remove;
  update public.member_cards set member_id = p_keep where member_id = p_remove;
  update public.assistance_records set member_id = p_keep where member_id = p_remove;
  update public.contacts set member_id = p_keep where member_id = p_remove;
  update public.email_log set member_id = p_keep where member_id = p_remove;
  update public.members set possible_duplicate_of = case when id = p_keep then null else p_keep end
  where possible_duplicate_of = p_remove;

  delete from public.members where id = p_remove;
  perform public.sync_member_fee_status(p_keep);
end;
$$;
revoke all on function public.merge_members(uuid, uuid) from public, anon;
grant execute on function public.merge_members(uuid, uuid) to authenticated;
