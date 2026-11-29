#!/usr/bin/env bash
# Configures custom SMTP for Supabase Auth e-mails (sign-up confirmation, password reset, magic links)
# of a hosted Supabase project, through the Supabase Management API.
#
# Without custom SMTP, Supabase only delivers Auth e-mails to members of the project's organisation and
# at a very low hourly rate, so every real instance (and the demo) needs it.
#
# Required environment:
#   SUPABASE_ACCESS_TOKEN    personal access token (sbp_...)
#   SUPABASE_PROJECT_REF     project ref
#   AUTH_SMTP_PASSWORD       SMTP password; for Resend, an API key with "Sending access"
#   AUTH_SMTP_SENDER_EMAIL   sender address on a domain verified in the SMTP provider
# Optional (defaults for Resend):
#   AUTH_SMTP_SENDER_NAME    default "Kin Charity Ops"
#   AUTH_SMTP_HOST           default smtp.resend.com
#   AUTH_SMTP_PORT           default 465
#   AUTH_SMTP_USER           default resend
#   AUTH_EMAIL_RATE_LIMIT    Auth e-mails per hour, default 30
#
# Secrets are never printed.
set -euo pipefail

: "${SUPABASE_ACCESS_TOKEN:?missing}" "${SUPABASE_PROJECT_REF:?missing}"
: "${AUTH_SMTP_PASSWORD:?missing}" "${AUTH_SMTP_SENDER_EMAIL:?missing}"

api="https://api.supabase.com/v1/projects/${SUPABASE_PROJECT_REF}/config/auth"

payload="$(jq -n \
  --arg admin_email "$AUTH_SMTP_SENDER_EMAIL" \
  --arg sender_name "${AUTH_SMTP_SENDER_NAME:-Kin Charity Ops}" \
  --arg host "${AUTH_SMTP_HOST:-smtp.resend.com}" \
  --arg port "${AUTH_SMTP_PORT:-465}" \
  --arg user "${AUTH_SMTP_USER:-resend}" \
  --arg pass "$AUTH_SMTP_PASSWORD" \
  --argjson rate "${AUTH_EMAIL_RATE_LIMIT:-30}" \
  '{
    external_email_enabled: true,
    smtp_admin_email: $admin_email,
    smtp_sender_name: $sender_name,
    smtp_host: $host,
    smtp_port: $port,
    smtp_user: $user,
    smtp_pass: $pass,
    rate_limit_email_sent: $rate
  }')"

response="$(mktemp)"
trap 'rm -f "$response"' EXIT
status="$(curl -sS -o "$response" -w '%{http_code}' -X PATCH "$api" \
  -H "Authorization: Bearer ${SUPABASE_ACCESS_TOKEN}" \
  -H 'Content-Type: application/json' \
  --data-binary @- <<<"$payload")"

if [[ "$status" != 2* ]]; then
  echo "Supabase Management API returned HTTP $status:" >&2
  jq -r '.message // .error // .' "$response" >&2 || cat "$response" >&2
  exit 1
fi

jq -r '"Auth SMTP configured: \(.smtp_host):\(.smtp_port) as \(.smtp_sender_name) <\(.smtp_admin_email)>, \(.rate_limit_email_sent) e-mails/hour."' "$response"
