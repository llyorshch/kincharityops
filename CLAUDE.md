# Kin Charity Ops — notes for AI assistants

- Everything in this repository is written in **English**: code, identifiers, SQL, comments, docs, commit messages.
  User-facing text goes through i18next with `en`, `es` and `ca-valencia` translations (keep all three in sync;
  `src/locales/locales.test.ts` enforces it).
- **This repository is public. Only fictitious data is allowed.** Never copy real-world data into it
  (spreadsheets, e-mails, photos, names, phone numbers, addresses, ID numbers, real organization catalogs).
  Demo data comes exclusively from `scripts/generate-seed.ts`. Do not bypass the pre-commit hook.
- Access control lives in PostgreSQL RLS (`supabase/migrations/`). Any new table needs RLS enabled, policies
  following the `pending/general/restricted/admin` model, an audit trigger, and a test in `supabase/tests/`.
- Sensitive columns go in a `*_private` table (readable by `restricted`+ only).
- Fee changes (payments, exemptions, reminders) require `public.can_manage_accounting()` (admins always),
  on top of the role. Personal-data erasure must also redact `audit_log` (see `erase_member`).
- Instance-specific branding/config lives in `INSTANCE_DIR` (default `instances/demo`); never hard-code an
  association's name, colors or catalogs in `src/`.
- Checks before committing: `npm run lint && npm run typecheck && npm test` (and `npm run test:db` when SQL changes).
