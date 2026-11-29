-- Association profile (managed by administrators from the app) and welcome e-mail support.

alter table public.instance_settings
  add column short_name text,
  add column legal_name text,
  add column tax_id text,
  add column logo_path text,
  add column contact_email text,
  add column bank_details text,
  add column welcome_email_note text;

comment on column public.instance_settings.short_name is 'Short name shown in the user interface.';
comment on column public.instance_settings.legal_name is 'Registered legal name, used in formal and legal communications.';
comment on column public.instance_settings.logo_path is 'Path of the logo inside the public "branding" storage bucket.';
comment on column public.instance_settings.bank_details is 'Free text with the payment details members need to pay their fee.';

-- The login page (anonymous) only needs the public identity of the association; the rest of the
-- settings (bank details, allowed domains, ...) are only readable by approved users.
revoke select on public.instance_settings from anon;
grant select (id, default_locale, short_name, legal_name, logo_path) on public.instance_settings to anon;
revoke select on public.instance_settings from authenticated;
grant select (id, default_locale, short_name, legal_name, logo_path, tax_id, contact_email) on public.instance_settings to authenticated;

-- Full settings (including bank details) for approved users, through a function so that column grants
-- above stay simple: pending users cannot read bank details or domain restrictions.
create function public.get_instance_settings()
returns setof public.instance_settings
language sql
stable
security definer
set search_path = ''
as $$
  select * from public.instance_settings where public.has_role('general');
$$;
revoke all on function public.get_instance_settings() from public, anon;
grant execute on function public.get_instance_settings() to authenticated;

-- Logos: public bucket (the logo is shown on the login page), only administrators can upload.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('branding', 'branding', true, 1048576, array['image/png', 'image/jpeg', 'image/svg+xml', 'image/webp'])
on conflict (id) do nothing;

create policy "admins upload branding" on storage.objects
  for insert to authenticated with check (bucket_id = 'branding' and public.has_role('admin'));
create policy "admins update branding" on storage.objects
  for update to authenticated using (bucket_id = 'branding' and public.has_role('admin'));
create policy "admins delete branding" on storage.objects
  for delete to authenticated using (bucket_id = 'branding' and public.has_role('admin'));

-- Members record who received the welcome e-mail and when (already: welcome_email_sent_on).
-- Outgoing e-mails are logged without their body (the body may contain personal data).
create table public.email_log (
  id bigint generated always as identity primary key,
  kind text not null,
  member_id uuid references public.members (id) on delete set null,
  recipient text not null,
  locale text not null,
  status text not null check (status in ('sent', 'failed')),
  error text,
  sent_by uuid references auth.users (id) on delete set null,
  sent_at timestamptz not null default now()
);
alter table public.email_log enable row level security;
create policy "staff read email log" on public.email_log for select to authenticated using (public.has_role('general'));
-- Rows are written by the Edge Function with the service role only.
