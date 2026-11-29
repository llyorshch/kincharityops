-- Member lifecycle and assistance linking.

-- When a member leaves: stamp the date and revoke their active member cards.
create function public.handle_member_status_change()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if new.status = 'left' and old.status is distinct from 'left' then
    new.left_on := coalesce(new.left_on, current_date);
    update public.member_cards set status = 'revoked' where member_id = new.id and status = 'active';
  elsif new.status <> 'left' and old.status = 'left' then
    -- Re-admission clears the leave data.
    new.left_on := null;
    new.leave_reason := null;
  end if;
  return new;
end;
$$;

create trigger handle_member_status_change
before update of status on public.members
for each row execute function public.handle_member_status_change();

-- Converting a contact also links the assistance records that were registered for that contact.
create or replace function public.convert_contact_to_member(
  p_contact_id uuid,
  p_first_name text,
  p_last_name text,
  p_origin public.member_origin default null
)
returns public.members
language plpgsql
set search_path = ''
as $$
declare
  c public.contacts;
  m public.members;
begin
  select * into c from public.contacts where id = p_contact_id for update;
  if not found then
    raise exception 'Contact not found';
  end if;
  if c.member_id is not null then
    raise exception 'Contact already converted';
  end if;

  insert into public.members (first_name, last_name, email, phone, origin, contact_id, gdpr_consent_at)
  values (
    p_first_name, p_last_name, c.email, c.phone,
    coalesce(p_origin, case c.entry_channel
      when 'web' then 'web' when 'email' then 'email' when 'phone' then 'phone'
      when 'in_person' then 'in_person' when 'whatsapp' then 'whatsapp' else 'other' end::public.member_origin),
    c.id, c.gdpr_consent_at
  )
  returning * into m;

  update public.contacts set status = 'converted', member_id = m.id where id = c.id;
  update public.assistance_records set member_id = m.id where contact_id = c.id and member_id is null;
  return m;
end;
$$;

-- Indexes for the paginated, searchable lists.
create extension if not exists pg_trgm with schema extensions;
-- PostgREST searches use per-column ILIKE filters, so index each searched column.
create index members_first_name_trgm_idx on public.members using gin (first_name extensions.gin_trgm_ops);
create index members_last_name_trgm_idx on public.members using gin (last_name extensions.gin_trgm_ops);
create index contacts_full_name_trgm_idx on public.contacts using gin (full_name extensions.gin_trgm_ops);
create index organizations_name_idx on public.organizations using gin (name extensions.gin_trgm_ops);
create index assistance_records_occurred_on_idx on public.assistance_records (occurred_on desc);
create index assistance_records_member_id_idx on public.assistance_records (member_id);
create index family_members_member_id_idx on public.family_members (member_id);
create index organization_contacts_organization_id_idx on public.organization_contacts (organization_id);
