-- Instance flags: switches set by whoever operates the instance (SQL / seed), never through the API.
-- Unlike instance_settings, not even administrators of the app can change them, which matters for the
-- public demo whose administrator credentials are public.

create table public.instance_flags (
  id boolean primary key default true check (id),
  -- When false, nobody can upload payment receipts (the public demo: anyone could upload files).
  receipt_uploads_enabled boolean not null default true
);
insert into public.instance_flags default values;

alter table public.instance_flags enable row level security;
-- No policies and no privileges: only reachable through the functions below.
revoke all on public.instance_flags from anon, authenticated;

create function public.receipt_uploads_enabled()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce((select receipt_uploads_enabled from public.instance_flags), true);
$$;
revoke all on function public.receipt_uploads_enabled() from public, anon;
grant execute on function public.receipt_uploads_enabled() to authenticated;

drop policy "accounting upload receipts" on storage.objects;
create policy "accounting upload receipts" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'receipts' and public.can_manage_accounting() and public.receipt_uploads_enabled());
