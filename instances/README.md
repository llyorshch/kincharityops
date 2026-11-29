# Instances

Each association runs its own instance of Kin Charity Ops (own Supabase project, own frontend build).
An instance directory contains:

- `brand.json` – name, colors, default locale, enabled sign-in providers, "Powered by" footer toggle.
- `logo.svg` – logo shown in the header and on the login screen.

Only the fictitious `demo` instance is stored in this public repository. Real instances must be kept
**outside** this repository (or in a private one) and selected at build time:

```bash
INSTANCE_DIR=/path/to/my-instance npm run build
```
