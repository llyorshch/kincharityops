<p align="center">
  <img src="docs/images/logo.png" alt="Kin Charity Ops" width="360">
</p>

<p align="center">
  <strong>Open-source management for family-oriented non-profit associations</strong><br>
  <a href="https://kincharityops-demo.pages.dev">Live demo</a> ·
  <a href="#screenshots">Screenshots</a> ·
  <a href="backlog.md">Backlog</a> ·
  <a href="LICENSE">AGPL-3.0</a>
</p>

# Kin Charity Ops

Open-source management app for **family-oriented non-profit associations**: membership requests,
members and families, membership fees, digital member cards, assistance records with tags, and a
knowledge base of partner organizations.

- **One instance per association**: same code, separate Supabase project and frontend build, with the
  association's own branding. A discreet "Powered by Kin Charity Ops" appears in the footer.
- **Privacy first**: two access levels enforced with PostgreSQL Row Level Security, sensitive fields in
  separate private tables, full audit log. Designed with the EU GDPR in mind.
- **Multilingual**: English, Spanish and Valencian (`en`, `es`, `ca-valencia`).
- **Sign-in**: e-mail + password, Google and Microsoft. New accounts must be approved by an administrator.

## Screenshots

All data shown is fictitious (generated demo seed).

**Dashboard**: what needs attention today, by area.

![Dashboard](docs/images/screenshot-dashboard.png)

**Membership fees**: who is up to date, who needs a reminder, and income per month.

![Membership fees](docs/images/screenshot-fees.png)

**Possible duplicates**: members that may be the same family, ready to merge or dismiss.

![Possible duplicates](docs/images/screenshot-duplicates.png)

## Stack

| Layer | Technology |
|---|---|
| Frontend | React, TypeScript, Vite, Tailwind CSS, TanStack Query, react-router, i18next |
| Backend | Supabase (PostgreSQL + RLS, Auth, Storage, Edge Functions) |
| Tests | Vitest, pgTAP (`supabase test db`) |
| CI/CD | GitHub Actions, Cloudflare Pages (demo) |

## Local development

Requirements: Node.js 22+, Docker (your user must be able to run `docker` without `sudo`).

```bash
npm install            # also enables the git hooks in .githooks/
npm run db:start       # starts the local Supabase stack (Postgres, Auth, Studio, Mailpit)
npm run env:local      # writes .env.local with the local Supabase URL and key
npm run dev            # http://127.0.0.1:5173
```

`npm run db:reset` re-applies all migrations and the fictitious seed. Demo users (password `demo-password`):

| E-mail | Role |
|---|---|
| `admin@demo.example` | Administrator |
| `restricted@demo.example` | Restricted access |
| `general@demo.example` | General access |
| `accounting@demo.example` | General access + accounting permission |
| `pending@demo.example` | Pending approval |

Useful local URLs: Supabase Studio at http://127.0.0.1:54323, Mailpit (sign-up and password e-mails) at
http://127.0.0.1:54324.

Other scripts: `npm test`, `npm run test:db`, `npm run lint`, `npm run typecheck`, `npm run seed:generate`.

### Google and Microsoft sign-in

1. Create OAuth credentials in Google Cloud Console and an app registration in Microsoft Entra ID.
   Redirect URI: `http://127.0.0.1:54321/auth/v1/callback` locally, `https://<project-ref>.supabase.co/auth/v1/callback` in the cloud.
2. Put the IDs and secrets in `supabase/.env` (git-ignored):
   ```
   SUPABASE_AUTH_EXTERNAL_GOOGLE_CLIENT_ID=...
   SUPABASE_AUTH_EXTERNAL_GOOGLE_SECRET=...
   SUPABASE_AUTH_EXTERNAL_AZURE_CLIENT_ID=...
   SUPABASE_AUTH_EXTERNAL_AZURE_SECRET=...
   ```
3. Set `"enabled": true` for the provider in `supabase/config.jsonc` and restart the stack.

Each instance chooses which buttons to show in `brand.json` (`authProviders`).

## Membership fees

**Fees** lists every member's fee situation (up to date, expiring soon, overdue, no payment yet, exempt)
with the income of the year, CSV export and bulk renewal reminders. Each member page has the payment
history, with the receipt in the private `receipts` storage bucket.

- The member status follows the payments: a current payment makes a member *active*; when the last
  period ends the member goes back to *pending payment* (trigger on `membership_fees` plus a nightly
  `pg_cron` job). *Exempt*, *issue* and *left* are never changed automatically.
- **Accounting permission** (`profiles.can_manage_accounting`, granted by administrators under **Users**):
  everyone can read fees, but only accounting managers and administrators can record, change or delete
  payments, grant or remove exemptions, attach receipts and send fee reminders. Enforced in RLS and in the
  `send-member-email` function (`public.can_manage_accounting()`).
- How many days before expiry a fee counts as "expiring soon" is set under **Settings → Privacy**.
- Receipt uploads can be switched off per instance with `update public.instance_flags set
  receipt_uploads_enabled = false;` (SQL only: not even app administrators can change instance flags).
  The public demo seed does this, because its credentials are public.

## Duplicates

Member and contact forms warn while typing when the person may already exist (same ID document, e-mail
or phone, or a very similar name, accent-insensitive). **Members → Possible duplicates** lists candidate
pairs: users with restricted access can merge them (payments, family, assistance records and contacts
move to the kept record and empty fields are filled in), and anyone can mark a pair as different families.

## Data protection (GDPR)

- **Privacy notice** per language, with a version stamped on each member's consent; public at `/privacy`.
- **Export** (rights of access and portability): a JSON file with everything stored about a member or
  contact. Restricted access.
- **Erasure** (right to erasure): administrators only. Members are anonymised (payments are kept for
  accounting); contacts are deleted. Personal data is also removed from the audit log snapshots.
- **Retention policy**: contacts that never joined and members who left are erased/anonymised after a
  configurable period, after reviewing the candidates under **Settings → Privacy**.
- **Requests register** (**Data requests**, restricted access): requests to exercise rights with their
  one-month deadline.
- **Audit log** (**Settings → Audit log**): who changed what and when, with field-level details.
- **Allowed e-mail domains** for sign-up (**Settings → Privacy**).

## Reports

**Reports** shows the figures needed for the annual report, audits and grant applications for any period
(and optionally a region): assistance by month, tag, channel, topic, referral and sex; members joining
and leaving, by status, region, special zone and origin; family size and children by age; contacts and
conversion. Totals are computed in the database (`report_*` functions) and include confidential records
without exposing personal data. Every chart and the full summary export to CSV (`;` separator for
Spanish/Valencian spreadsheets). Record-level exports (assistance records, member list) are only available
to users with restricted access.

## E-mail

When a member is created (directly or from a contact) the app can send a **welcome e-mail** with the
membership number, the fee and the association's bank details. It is sent by the
`send-member-email` Edge Function over SMTP, in English, Spanish or Valencian. The same function sends
the fee renewal reminders.

- **Locally** e-mails are caught by Mailpit (http://127.0.0.1:54324); nothing leaves your machine.
- **In the public demo** nothing is sent (`EMAIL_DELIVERY=capture`, set by the deploy workflow): the
  rendered e-mail is stored in `email_log` and shown as a preview in the member's “Welcome e-mail” card.
  The demo credentials are public, so real delivery would let anyone send e-mail in the instance's name.
- **In production** set the SMTP secrets of each instance:
  ```bash
  supabase secrets set SMTP_HOST=smtp.example.com SMTP_PORT=465 SMTP_SECURE=true \
    SMTP_USER=... SMTP_PASSWORD=... SMTP_FROM=no-reply@your-domain
  ```
  Hosted Supabase Edge Functions cannot use ports 25/587, so use an SMTP provider on port 465.
  The recommended provider is [Resend](https://resend.com) (free tier of 3,000 e-mails/month; see the
  data location note below): verify the sending domain in Resend, create an API key and use
  `SMTP_HOST=smtp.resend.com SMTP_PORT=465 SMTP_SECURE=true SMTP_USER=resend SMTP_PASSWORD=<API key>`.
  For data kept in the EU, use [Scaleway Transactional Email](https://www.scaleway.com/en/transactional-email-tem/)
  instead (see the data location note below).
  Without SMTP configuration the function reports an error and nothing is sent.

Every attempt is recorded in `email_log` with its subject; the body is stored only for captured e-mails.

### Auth e-mails (sign-up confirmation, password reset)

These are sent by Supabase Auth, not by the app. Supabase's built-in mailer only delivers to members of
the project's organisation and at a very low rate, so every hosted instance needs custom SMTP.
`scripts/configure-auth-smtp.sh` sets it through the Supabase Management API (Resend defaults):

```bash
SUPABASE_ACCESS_TOKEN=sbp_... SUPABASE_PROJECT_REF=<ref> \
AUTH_SMTP_PASSWORD=<Resend API key> AUTH_SMTP_SENDER_EMAIL=no-reply@your-domain \
AUTH_SMTP_SENDER_NAME="Your association" bash scripts/configure-auth-smtp.sh
```

The demo deploy runs it automatically when the `demo` environment has the `RESEND_API_KEY` secret and
the `AUTH_SMTP_SENDER_EMAIL` (and optionally `AUTH_SMTP_SENDER_NAME`) variables. In Resend, create the
domain (the EU sending region, `eu-west-1`, is recommended for delivery speed in Europe), add its
DNS records (DKIM, SPF via the `send` subdomain) and use an API key
restricted to *Sending access* for that domain.

**Data location.** Resend's sending region only decides where e-mails are sent from. Resend stores
customer data (message content, delivery logs, account records) in the United States whatever the
region, and transfers rely on the Standard Contractual Clauses in its DPA and the EU-U.S. Data Privacy
Framework (see [Resend GDPR](https://resend.com/security/gdpr)). Take this into account in the
association's record of processing activities, or choose an EU-hosted SMTP provider instead.

**European alternative: Scaleway Transactional Email.** Scaleway (France) runs the service only in its
Paris region and states that e-mail content, metadata, logs and backups are stored and processed in
France, with no copies outside the EU (see
[TEM data privacy](https://www.scaleway.com/en/docs/transactional-email/reference-content/data-privacy/)).
It offers an SMTP relay with TLS on port 465, so both the app's e-mails and the Auth e-mails work by
changing configuration only:

1. In the Scaleway console, add and verify the sending domain (SPF, DKIM and MX records) and create an
   API key; the console shows the SMTP host and the user name to use.
2. App e-mails (`send-member-email`):
   ```bash
   supabase secrets set SMTP_HOST=<Scaleway SMTP host> SMTP_PORT=465 SMTP_SECURE=true \
     SMTP_USER=<user name from the console> SMTP_PASSWORD=<API secret key> SMTP_FROM=no-reply@your-domain
   ```
3. Auth e-mails: run `scripts/configure-auth-smtp.sh` with `AUTH_SMTP_HOST`, `AUTH_SMTP_USER` and
   `AUTH_SMTP_PASSWORD` set to the same values.

Check the current free allowance and prices on Scaleway's pricing page before choosing.
[Brevo](https://www.brevo.com/products/transactional-email/) (France, data hosted in France and
Germany) is another EU-hosted option with an SMTP relay on port 465.

## Association details

Administrators edit the association's short name (UI), legal name (formal communications), tax ID,
contact e-mail, logo, membership fee and bank details under **Settings → Association**. These values
override the build-time defaults of the instance's `brand.json`. Anonymous visitors can only read the
name and logo; bank details are visible to approved users only.

## Access model

| Role | Can do |
|---|---|
| `pending` | Nothing until an administrator approves the account. |
| `general` | Read/write operational data. Can *write* private notes but not read them. Cannot see assistance records with a sensitive tag. |
| `restricted` | Everything above, including private data and sensitive records. |
| `admin` | Everything, plus users, catalogs, settings and the audit log. |

The rules live in `supabase/migrations/` and are covered by `supabase/tests/rls.test.sql`.

Restricting access to **authorized devices** is delegated to the infrastructure in front of each
production instance (for example Cloudflare Access / Zero Trust with device posture checks).

## Instances and branding

See [`instances/README.md`](instances/README.md). Only the fictitious `demo` instance is stored here.
Build another instance with `INSTANCE_DIR=/path/outside/repo npm run build`.

## Deployment

The frontend is a static site (`dist/`) that can be served by any static host; the backend is either
Supabase Cloud or self-hosted Supabase.

The public demo is deployed by `.github/workflows/deploy-demo.yml` on every push to `main`:
migrations + fictitious seed to the demo Supabase project, then the build to Cloudflare Pages.
The demo database is reset nightly. Required configuration (GitHub environment `demo`):

| Name | Type | Purpose |
|---|---|---|
| `SUPABASE_ACCESS_TOKEN` | secret | Supabase CLI personal access token |
| `SUPABASE_DB_PASSWORD` | secret | Demo database password |
| `CLOUDFLARE_API_TOKEN` | secret | Token with *Cloudflare Pages: Edit* |
| `KCO_FORBIDDEN_PATTERNS` | secret | Private deny-list for the data guardrail (one regex per line) |
| `SUPABASE_PROJECT_REF` | variable | Demo project reference |
| `SUPABASE_PUBLISHABLE_KEY` | variable | Demo publishable (anon) key |
| `CLOUDFLARE_ACCOUNT_ID` | variable | Cloudflare account |
| `CLOUDFLARE_PAGES_PROJECT` | variable | Pages project name |

## Data protection rules for contributors

This repository is **public**. It must only ever contain **fictitious** data.

- Never commit real spreadsheets, e-mails, documents, photos, names, addresses or ID numbers.
- Demo data is generated by `scripts/generate-seed.ts` (faker, fixed seed, `@example.org` addresses).
- `scripts/check-forbidden-data.sh` runs as a pre-commit hook and in CI. It blocks data file types,
  valid Spanish DNI/NIE numbers, non-example e-mail addresses and a private deny-list of patterns kept
  outside the repository (`~/.config/kincharityops/forbidden-patterns.txt` locally, a secret in CI).

## License

[GNU Affero General Public License v3.0](LICENSE).
