#!/usr/bin/env bash
# Writes .env.local for the Vite dev server from the running local Supabase stack.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
eval "$(npx supabase status -o env | grep -E '^(API_URL|PUBLISHABLE_KEY|ANON_KEY)=')"
key="${PUBLISHABLE_KEY:-${ANON_KEY:-}}"
cat > .env.local <<ENV
VITE_SUPABASE_URL=${API_URL}
VITE_SUPABASE_PUBLISHABLE_KEY=${key}
ENV
echo "Wrote .env.local"
