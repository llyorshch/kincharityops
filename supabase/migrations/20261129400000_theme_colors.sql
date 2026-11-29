-- Theme colours editable by administrators (override the build-time defaults of brand.json).
alter table public.instance_settings
  add column primary_color text check (primary_color ~ '^#[0-9A-Fa-f]{6}$'),
  add column primary_foreground_color text check (primary_foreground_color ~ '^#[0-9A-Fa-f]{6}$'),
  add column accent_color text check (accent_color ~ '^#[0-9A-Fa-f]{6}$');

-- Colours are needed on the login page, so they are public like the name and logo.
grant select (primary_color, primary_foreground_color, accent_color) on public.instance_settings to anon, authenticated;
