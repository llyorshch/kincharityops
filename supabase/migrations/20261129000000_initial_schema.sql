-- Kin Charity Ops — initial schema
--
-- Access model (enforced with Row Level Security):
--   pending     : signed up, waiting for an administrator. Can only read/update its own profile.
--   general     : day-to-day staff/volunteers. Read/write operational data. Can WRITE but not READ
--                 the *_private tables, and cannot see assistance records carrying a sensitive tag.
--   restricted  : small trusted group. Full read/write access to every data table, including private data.
--   admin       : everything above plus user management, catalogs, settings and the audit log.
--
-- Sensitive columns live in separate 1:1 "*_private" tables so that access can be enforced per row.

create extension if not exists pgcrypto with schema extensions;

-- ---------------------------------------------------------------------------------------------------
-- Enums
-- ---------------------------------------------------------------------------------------------------
create type public.app_role as enum ('pending', 'general', 'restricted', 'admin');
create type public.channel as enum ('web', 'email', 'in_person', 'phone', 'whatsapp', 'social_media', 'other');
create type public.contact_status as enum ('pending', 'contacted', 'converted', 'discarded');
create type public.member_status as enum ('pending_payment', 'active', 'exempt', 'issue', 'left');
create type public.member_origin as enum (
  'web', 'email', 'phone', 'in_person', 'whatsapp', 'recruitment_campaign', 'partner_agreement', 'board', 'other'
);
create type public.document_type as enum ('nif', 'nie', 'passport', 'other');
create type public.single_parent_title_category as enum ('general', 'special', 'none', 'in_progress');
create type public.family_relationship as enum ('child', 'foster_child', 'other');
create type public.payment_method as enum ('bizum', 'bank_transfer', 'cash', 'other');
create type public.card_status as enum ('active', 'expired', 'revoked');
create type public.sex as enum ('female', 'male', 'other', 'unspecified');
create type public.organization_type as enum (
  'internal', 'regional_government', 'city_council', 'provincial_council', 'association',
  'social_services', 'partner_company', 'supplier', 'other'
);

-- ---------------------------------------------------------------------------------------------------
-- Profiles and role helpers
-- ---------------------------------------------------------------------------------------------------
create table public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  email text not null,
  full_name text,
  role public.app_role not null default 'pending',
  locale text check (locale in ('en', 'es', 'ca-valencia')),
  onboarding_completed_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- Role of the current user (security definer so it can be used inside RLS policies without recursion).
create function public.current_app_role()
returns public.app_role
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce((select role from public.profiles where id = auth.uid()), 'pending'::public.app_role);
$$;

create function public.has_role(minimum public.app_role)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select public.current_app_role() >= minimum;
$$;

-- ---------------------------------------------------------------------------------------------------
-- Instance settings (single row) and catalogs
-- ---------------------------------------------------------------------------------------------------
create table public.instance_settings (
  id boolean primary key default true check (id),
  default_locale text not null default 'en' check (default_locale in ('en', 'es', 'ca-valencia')),
  membership_fee_amount numeric(10, 2) not null default 30.00,
  membership_fee_months integer not null default 12 check (membership_fee_months > 0),
  -- When not empty, only e-mail addresses from these domains can sign up.
  allowed_email_domains text[] not null default '{}',
  updated_at timestamptz not null default now()
);
insert into public.instance_settings default values;

-- Translatable catalog texts are stored as {"en": "...", "es": "...", "ca-valencia": "..."}.
create table public.regions (
  id uuid primary key default gen_random_uuid(),
  code text not null unique,
  name jsonb not null,
  is_active boolean not null default true
);

create table public.special_zones (
  id uuid primary key default gen_random_uuid(),
  code text not null unique,
  name jsonb not null,
  description jsonb,
  is_active boolean not null default true
);

create table public.tags (
  id uuid primary key default gen_random_uuid(),
  code text not null unique,
  name jsonb not null,
  scope jsonb,
  description jsonb,
  color text check (color ~ '^#[0-9A-Fa-f]{6}$'),
  is_sensitive boolean not null default false,
  is_active boolean not null default true,
  sort_order integer not null default 0
);

-- ---------------------------------------------------------------------------------------------------
-- Knowledge base
-- ---------------------------------------------------------------------------------------------------
create table public.organizations (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  type public.organization_type not null default 'other',
  municipality text,
  region_id uuid references public.regions (id),
  phones text[] not null default '{}',
  emails text[] not null default '{}',
  website text,
  address text,
  agreement text,
  notes text,
  created_at timestamptz not null default now(),
  created_by uuid default auth.uid() references auth.users (id) on delete set null,
  updated_at timestamptz not null default now(),
  updated_by uuid references auth.users (id) on delete set null
);

create table public.organization_contacts (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations (id) on delete cascade,
  full_name text not null,
  position text,
  phones text[] not null default '{}',
  emails text[] not null default '{}',
  address text,
  liaison text,
  verified_on date,
  notes text,
  created_at timestamptz not null default now(),
  created_by uuid default auth.uid() references auth.users (id) on delete set null,
  updated_at timestamptz not null default now(),
  updated_by uuid references auth.users (id) on delete set null
);

create table public.referral_bodies (
  id uuid primary key default gen_random_uuid(),
  name jsonb not null,
  organization_id uuid references public.organizations (id) on delete set null,
  is_active boolean not null default true
);

-- ---------------------------------------------------------------------------------------------------
-- Contacts (first contact / membership requests)
-- ---------------------------------------------------------------------------------------------------
create table public.contacts (
  id uuid primary key default gen_random_uuid(),
  contact_number integer generated always as identity unique,
  contacted_on date not null default current_date,
  full_name text not null,
  email text,
  phone text,
  entry_channel public.channel not null,
  responded boolean not null default false,
  response_channel public.channel,
  responded_on date,
  status public.contact_status not null default 'pending',
  discard_reason text,
  member_id uuid, -- FK added after members
  handled_by uuid references auth.users (id) on delete set null,
  gdpr_consent_at timestamptz,
  created_at timestamptz not null default now(),
  created_by uuid default auth.uid() references auth.users (id) on delete set null,
  updated_at timestamptz not null default now(),
  updated_by uuid references auth.users (id) on delete set null
);

create table public.contact_private (
  contact_id uuid primary key references public.contacts (id) on delete cascade,
  message text
);

-- ---------------------------------------------------------------------------------------------------
-- Members (one member = one family)
-- ---------------------------------------------------------------------------------------------------
create sequence public.member_number_seq;

create table public.members (
  id uuid primary key default gen_random_uuid(),
  member_number integer not null unique default nextval('public.member_number_seq'),
  joined_on date not null default current_date,
  first_name text not null,
  last_name text not null,
  email text,
  phone text,
  postal_code text check (postal_code ~ '^[0-9]{5}$'),
  municipality text,
  region_id uuid references public.regions (id),
  origin public.member_origin,
  status public.member_status not null default 'pending_payment',
  issue_reason text,
  possible_duplicate_of uuid references public.members (id) on delete set null,
  contact_id uuid references public.contacts (id) on delete set null,
  welcome_email_sent_on date,
  in_broadcast_groups boolean not null default false,
  gdpr_consent_at timestamptz,
  gdpr_consent_version text,
  communications_consent boolean not null default false,
  left_on date,
  leave_reason text,
  created_at timestamptz not null default now(),
  created_by uuid default auth.uid() references auth.users (id) on delete set null,
  updated_at timestamptz not null default now(),
  updated_by uuid references auth.users (id) on delete set null
);
alter sequence public.member_number_seq owned by public.members.member_number;

alter table public.contacts
  add constraint contacts_member_id_fkey foreign key (member_id) references public.members (id) on delete set null;

create table public.member_private (
  member_id uuid primary key references public.members (id) on delete cascade,
  document_type public.document_type,
  document_number text unique,
  address text,
  fee_exempt boolean not null default false,
  fee_exemption_reason text,
  single_parent_title_number text,
  single_parent_title_category public.single_parent_title_category,
  family_has_care_needs boolean not null default false,
  notes text
);

create table public.member_special_zones (
  member_id uuid not null references public.members (id) on delete cascade,
  special_zone_id uuid not null references public.special_zones (id) on delete cascade,
  primary key (member_id, special_zone_id)
);

create table public.family_members (
  id uuid primary key default gen_random_uuid(),
  member_id uuid not null references public.members (id) on delete cascade,
  relationship public.family_relationship not null default 'child',
  birth_year integer not null check (birth_year between 1900 and 2200),
  created_at timestamptz not null default now()
);

create table public.membership_fees (
  id uuid primary key default gen_random_uuid(),
  member_id uuid not null references public.members (id) on delete cascade,
  paid_on date not null,
  amount numeric(10, 2) not null check (amount >= 0),
  payment_method public.payment_method not null,
  period_start date not null,
  period_end date not null,
  receipt_path text,
  validated_by uuid references auth.users (id) on delete set null,
  created_at timestamptz not null default now(),
  check (period_end > period_start)
);

create table public.member_cards (
  id uuid primary key default gen_random_uuid(),
  member_id uuid not null references public.members (id) on delete cascade,
  issued_on date not null default current_date,
  expires_on date not null,
  qr_token text not null unique default encode(extensions.gen_random_bytes(18), 'base64'),
  google_wallet_object_id text,
  apple_pass_serial text,
  status public.card_status not null default 'active',
  created_at timestamptz not null default now()
);

-- ---------------------------------------------------------------------------------------------------
-- Assistance records
-- ---------------------------------------------------------------------------------------------------
create table public.assistance_records (
  id uuid primary key default gen_random_uuid(),
  occurred_on date not null default current_date,
  member_id uuid references public.members (id) on delete set null,
  contact_id uuid references public.contacts (id) on delete set null,
  person_name text,
  sex public.sex not null default 'unspecified',
  channels public.channel[] not null default '{}',
  info_membership boolean not null default false,
  info_social_action boolean not null default false,
  info_activities boolean not null default false,
  title_information boolean not null default false,
  title_processing boolean not null default false,
  handled_by uuid default auth.uid() references auth.users (id) on delete set null,
  created_at timestamptz not null default now(),
  created_by uuid default auth.uid() references auth.users (id) on delete set null,
  updated_at timestamptz not null default now(),
  updated_by uuid references auth.users (id) on delete set null,
  check (member_id is not null or contact_id is not null or person_name is not null)
);

create table public.assistance_record_private (
  record_id uuid primary key references public.assistance_records (id) on delete cascade,
  procedures text,
  confidential_notes text
);

create table public.assistance_record_tags (
  record_id uuid not null references public.assistance_records (id) on delete cascade,
  tag_id uuid not null references public.tags (id) on delete restrict,
  primary key (record_id, tag_id)
);

create table public.assistance_record_referrals (
  record_id uuid not null references public.assistance_records (id) on delete cascade,
  referral_body_id uuid not null references public.referral_bodies (id) on delete restrict,
  primary key (record_id, referral_body_id)
);

create function public.assistance_record_is_sensitive(p_record_id uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from public.assistance_record_tags art
    join public.tags t on t.id = art.tag_id
    where art.record_id = p_record_id and t.is_sensitive
  );
$$;

-- ---------------------------------------------------------------------------------------------------
-- Audit log
-- ---------------------------------------------------------------------------------------------------
create table public.audit_log (
  id bigint generated always as identity primary key,
  table_name text not null,
  record_id text,
  action text not null,
  changed_by uuid,
  changed_at timestamptz not null default now(),
  old_data jsonb,
  new_data jsonb
);

create function public.audit_trigger()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  rec jsonb;
begin
  rec := case when tg_op = 'DELETE' then to_jsonb(old) else to_jsonb(new) end;
  insert into public.audit_log (table_name, record_id, action, changed_by, old_data, new_data)
  values (
    tg_table_name,
    coalesce(rec ->> 'id', rec ->> 'member_id', rec ->> 'contact_id', rec ->> 'record_id'),
    tg_op,
    auth.uid(),
    case when tg_op in ('UPDATE', 'DELETE') then to_jsonb(old) end,
    case when tg_op in ('INSERT', 'UPDATE') then to_jsonb(new) end
  );
  return null;
end;
$$;

create function public.set_updated_fields()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at := now();
  if to_jsonb(new) ? 'updated_by' then
    new := jsonb_populate_record(new, jsonb_build_object('updated_by', auth.uid()));
  end if;
  return new;
end;
$$;

do $$
declare
  t text;
begin
  foreach t in array array[
    'profiles', 'instance_settings', 'organizations', 'organization_contacts', 'contacts', 'members',
    'assistance_records'
  ] loop
    execute format(
      'create trigger set_updated_fields before update on public.%I for each row execute function public.set_updated_fields()',
      t
    );
  end loop;

  foreach t in array array[
    'profiles', 'instance_settings', 'regions', 'special_zones', 'tags', 'organizations',
    'organization_contacts', 'referral_bodies', 'contacts', 'contact_private', 'members', 'member_private',
    'member_special_zones', 'family_members', 'membership_fees', 'member_cards', 'assistance_records',
    'assistance_record_private', 'assistance_record_tags', 'assistance_record_referrals'
  ] loop
    execute format(
      'create trigger audit after insert or update or delete on public.%I for each row execute function public.audit_trigger()',
      t
    );
  end loop;
end;
$$;

-- ---------------------------------------------------------------------------------------------------
-- New users: create a pending profile, honouring the allowed e-mail domains setting
-- ---------------------------------------------------------------------------------------------------
create function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  allowed text[];
begin
  select allowed_email_domains into allowed from public.instance_settings;
  if coalesce(array_length(allowed, 1), 0) > 0
     and not (lower(split_part(new.email, '@', 2)) = any (select lower(d) from unnest(allowed) d)) then
    raise exception 'E-mail domain not allowed for this instance' using errcode = '42501';
  end if;

  insert into public.profiles (id, email, full_name)
  values (new.id, new.email, coalesce(new.raw_user_meta_data ->> 'full_name', new.raw_user_meta_data ->> 'name'));
  return new;
end;
$$;

create trigger on_auth_user_created
after insert on auth.users
for each row execute function public.handle_new_user();

-- Application users who are not admins may not change roles. Direct database access (migrations, seeds,
-- service role) has no auth.uid() and is trusted.
create function public.protect_profile_role()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if new.role is distinct from old.role and auth.uid() is not null and not public.has_role('admin') then
    raise exception 'Only administrators can change roles' using errcode = '42501';
  end if;
  return new;
end;
$$;

create trigger protect_profile_role
before update on public.profiles
for each row execute function public.protect_profile_role();

-- ---------------------------------------------------------------------------------------------------
-- Business functions
-- ---------------------------------------------------------------------------------------------------
-- Converts a contact into a member, assigning the next member number.
create function public.convert_contact_to_member(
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
  return m;
end;
$$;

-- ---------------------------------------------------------------------------------------------------
-- Row Level Security
-- ---------------------------------------------------------------------------------------------------
alter table public.profiles enable row level security;
alter table public.instance_settings enable row level security;
alter table public.regions enable row level security;
alter table public.special_zones enable row level security;
alter table public.tags enable row level security;
alter table public.organizations enable row level security;
alter table public.organization_contacts enable row level security;
alter table public.referral_bodies enable row level security;
alter table public.contacts enable row level security;
alter table public.contact_private enable row level security;
alter table public.members enable row level security;
alter table public.member_private enable row level security;
alter table public.member_special_zones enable row level security;
alter table public.family_members enable row level security;
alter table public.membership_fees enable row level security;
alter table public.member_cards enable row level security;
alter table public.assistance_records enable row level security;
alter table public.assistance_record_private enable row level security;
alter table public.assistance_record_tags enable row level security;
alter table public.assistance_record_referrals enable row level security;
alter table public.audit_log enable row level security;

-- Profiles
create policy "own profile or admin can read" on public.profiles
  for select to authenticated using (id = auth.uid() or public.has_role('admin'));
create policy "own profile or admin can update" on public.profiles
  for update to authenticated using (id = auth.uid() or public.has_role('admin'));

-- Settings: readable by any approved user (and anonymously, for login screen language), editable by admins.
create policy "anyone can read settings" on public.instance_settings for select to anon, authenticated using (true);
create policy "admins update settings" on public.instance_settings
  for update to authenticated using (public.has_role('admin'));

-- Catalogs: readable by approved users, managed by admins.
do $$
declare
  t text;
begin
  foreach t in array array['regions', 'special_zones', 'tags', 'referral_bodies'] loop
    execute format(
      'create policy "approved users read" on public.%I for select to authenticated using (public.has_role(''general''))', t);
    execute format(
      'create policy "admins manage" on public.%I for all to authenticated using (public.has_role(''admin'')) with check (public.has_role(''admin''))', t);
  end loop;

  -- Operational tables: full access for general and above.
  foreach t in array array[
    'organizations', 'organization_contacts', 'contacts', 'members', 'member_special_zones', 'family_members',
    'membership_fees', 'member_cards'
  ] loop
    execute format(
      'create policy "staff full access" on public.%I for all to authenticated using (public.has_role(''general'')) with check (public.has_role(''general''))', t);
  end loop;

  -- Private tables: general can write, only restricted and above can read.
  foreach t in array array['contact_private', 'member_private', 'assistance_record_private'] loop
    execute format(
      'create policy "restricted read" on public.%I for select to authenticated using (public.has_role(''restricted''))', t);
    execute format(
      'create policy "staff insert" on public.%I for insert to authenticated with check (public.has_role(''general''))', t);
    execute format(
      'create policy "restricted update" on public.%I for update to authenticated using (public.has_role(''restricted''))', t);
    execute format(
      'create policy "restricted delete" on public.%I for delete to authenticated using (public.has_role(''restricted''))', t);
  end loop;
end;
$$;

-- Assistance records: rows with a sensitive tag are only visible to restricted and above.
create policy "read non-sensitive or restricted" on public.assistance_records
  for select to authenticated
  using (public.has_role('restricted') or (public.has_role('general') and not public.assistance_record_is_sensitive(id)));
create policy "staff insert" on public.assistance_records
  for insert to authenticated with check (public.has_role('general'));
create policy "staff update non-sensitive or restricted" on public.assistance_records
  for update to authenticated
  using (public.has_role('restricted') or (public.has_role('general') and not public.assistance_record_is_sensitive(id)));
create policy "restricted delete" on public.assistance_records
  for delete to authenticated using (public.has_role('restricted'));

do $$
declare
  t text;
begin
  foreach t in array array['assistance_record_tags', 'assistance_record_referrals'] loop
    execute format($f$
      create policy "read when record visible" on public.%I for select to authenticated
        using (public.has_role('restricted') or (public.has_role('general') and not public.assistance_record_is_sensitive(record_id)))
    $f$, t);
    execute format($f$
      create policy "staff write" on public.%I for insert to authenticated with check (public.has_role('general'))
    $f$, t);
    execute format($f$
      create policy "delete when record visible" on public.%I for delete to authenticated
        using (public.has_role('restricted') or (public.has_role('general') and not public.assistance_record_is_sensitive(record_id)))
    $f$, t);
  end loop;
end;
$$;

-- Audit log: admins only (contains full row snapshots, including private data).
create policy "admins read audit log" on public.audit_log for select to authenticated using (public.has_role('admin'));

-- ---------------------------------------------------------------------------------------------------
-- Grants
-- ---------------------------------------------------------------------------------------------------
revoke all on function public.convert_contact_to_member(uuid, text, text, public.member_origin) from public, anon;
grant execute on function public.convert_contact_to_member(uuid, text, text, public.member_origin) to authenticated;
