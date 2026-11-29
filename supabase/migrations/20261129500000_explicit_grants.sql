-- Explicit table privileges for the Data API roles.
--
-- Newer Supabase Cloud projects no longer grant anon/authenticated access to tables created in
-- `public` by default (the local stack still does). Every table has RLS enabled, so row access is
-- still decided by the policies; these grants only make the tables reachable at all.
--
-- `anon` gets nothing here: unauthenticated visitors only read the public branding columns of
-- instance_settings, granted in earlier migrations.

grant usage on schema public to anon, authenticated, service_role;

grant select, insert, update, delete on all tables in schema public to authenticated;
grant all on all tables in schema public to service_role;
grant usage, select on all sequences in schema public to authenticated, service_role;
grant execute on all functions in schema public to service_role;

-- Functions used by RLS policies and triggers run as the calling role.
grant execute on function public.has_role(public.app_role) to authenticated;
grant execute on function public.current_app_role() to authenticated;

-- Keep instance_settings column-restricted for reads (bank details only via get_instance_settings()).
revoke select on public.instance_settings from authenticated;
grant select (
  id, default_locale, short_name, legal_name, logo_path, tax_id, contact_email,
  primary_color, primary_foreground_color, accent_color
) on public.instance_settings to authenticated;

-- Same behaviour for tables created by future migrations.
alter default privileges in schema public grant select, insert, update, delete on tables to authenticated;
alter default privileges in schema public grant all on tables to service_role;
alter default privileges in schema public grant usage, select on sequences to authenticated, service_role;
