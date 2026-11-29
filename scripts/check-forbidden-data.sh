#!/usr/bin/env bash
# Guardrail: prevents real-world (non-fictitious) data from entering this public repository.
#
# Usage:
#   scripts/check-forbidden-data.sh --staged   # check files staged for commit (pre-commit hook)
#   scripts/check-forbidden-data.sh --all      # check every tracked file (CI)
#
# Checks:
#   1. Blocked file types (spreadsheets, e-mails, office documents, photos).
#   2. Private deny-list patterns (names of real organisations, domains, ...). The list is NOT stored
#      in the repo: it is read from $KCO_FORBIDDEN_PATTERNS (newline separated, used in CI as a secret)
#      and/or from ~/.config/kincharityops/forbidden-patterns.txt.
#   3. Spanish national ID numbers (DNI/NIE) with a valid check letter.
#   4. E-mail addresses outside the allow-listed fictitious/project domains.
set -euo pipefail

mode="${1:---staged}"
cd "$(git rev-parse --show-toplevel)"

if [[ "$mode" == "--staged" ]]; then
  mapfile -t files < <(git diff --cached --name-only --diff-filter=ACMR)
  read_file() { git show ":$1"; }
else
  mapfile -t files < <(git ls-files)
  read_file() { cat -- "$1"; }
fi

errors=0
fail() { echo "✖ $*" >&2; errors=$((errors + 1)); }

# Files allowed to contain the regexes/examples used by this very guardrail.
self_allow='^(scripts/check-forbidden-data\.sh)$'

# 1. Blocked file types -------------------------------------------------------------------------
blocked_ext='\.(xlsx|xls|xlsm|ods|csv|tsv|eml|msg|mbox|pdf|doc|docx|heic|jpe?g|dump|backup)$'
for f in "${files[@]}"; do
  if [[ "$f" =~ $blocked_ext ]] && ! [[ "$f" =~ ^instances/demo/ ]]; then
    fail "blocked file type: $f"
  fi
done

# 2. Private deny-list -----------------------------------------------------------------------------
patterns=()
if [[ -n "${KCO_FORBIDDEN_PATTERNS:-}" ]]; then
  while IFS= read -r p; do [[ -n "$p" && "$p" != \#* ]] && patterns+=("$p"); done <<<"$KCO_FORBIDDEN_PATTERNS"
fi
local_list="${HOME}/.config/kincharityops/forbidden-patterns.txt"
if [[ -f "$local_list" ]]; then
  while IFS= read -r p; do [[ -n "$p" && "$p" != \#* ]] && patterns+=("$p"); done <"$local_list"
fi
if [[ ${#patterns[@]} -eq 0 ]]; then
  echo "⚠ no private deny-list configured (KCO_FORBIDDEN_PATTERNS or $local_list)" >&2
fi

# 3/4. Content scans -------------------------------------------------------------------------------
dni_letters="TRWAGMYFPDXBNJZSQVHLCKE"
valid_dni() { # $1 = 8 digits, $2 = letter
  local n=$((10#$1))
  [[ "${dni_letters:$((n % 23)):1}" == "$2" ]]
}
nie_prefix() { case "$1" in X) echo 0 ;; Y) echo 1 ;; Z) echo 2 ;; esac; }

allowed_email_domains='(example\.(org|com|net)|[a-z0-9-]+\.example|kincharityops\.[a-z.]+|users\.noreply\.github\.com|anthropic\.com)$'

for f in "${files[@]}"; do
  [[ -f "$f" || "$mode" == "--staged" ]] || continue
  [[ "$f" =~ $self_allow ]] && continue
  [[ "$f" == "package-lock.json" ]] && continue
  # Skip binary files (NUL bytes in the first 8 KB). `|| true`: head closing the pipe early is expected.
  nul_bytes="$( (read_file "$f" 2>/dev/null | head -c 8000 | LC_ALL=C tr -dc '\000' | wc -c) || true)"
  if [[ "${nul_bytes:-0}" -gt 0 ]]; then continue; fi
  content="$(read_file "$f" 2>/dev/null)" || continue

  for p in "${patterns[@]}"; do
    if printf '%s' "$content" | grep -qiE -- "$p"; then
      fail "forbidden pattern found in $f (pattern from private deny-list)"
    fi
  done

  while read -r m; do
    [[ -z "$m" ]] && continue
    if [[ "$m" =~ ^([0-9]{8})([A-Z])$ ]] && valid_dni "${BASH_REMATCH[1]}" "${BASH_REMATCH[2]}"; then
      fail "possible real DNI in $f"
    elif [[ "$m" =~ ^([XYZ])([0-9]{7})([A-Z])$ ]] &&
      valid_dni "$(nie_prefix "${BASH_REMATCH[1]}")${BASH_REMATCH[2]}" "${BASH_REMATCH[3]}"; then
      fail "possible real NIE in $f"
    fi
  done < <(printf '%s' "$content" | grep -oE '\b([0-9]{8}|[XYZ][0-9]{7})[A-Z]\b' || true)

  while read -r email; do
    [[ -z "$email" ]] && continue
    domain="${email##*@}"
    if ! [[ "${domain,,}" =~ $allowed_email_domains ]]; then
      fail "non-fictitious e-mail address in $f: $email (use @example.org)"
    fi
  done < <(printf '%s' "$content" | grep -oiE '\b[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,}\b' || true)
done

if [[ $errors -gt 0 ]]; then
  echo "" >&2
  echo "Blocked: $errors problem(s). This repository is public and must only contain fictitious data." >&2
  exit 1
fi
echo "✔ forbidden-data check passed (${#files[@]} file(s))"
