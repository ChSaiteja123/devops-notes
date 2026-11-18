#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  printf 'Usage: %s <readable-log-file>\n' "$0" >&2
  exit 2
fi

log_file=$1
if [[ ! -f "$log_file" || ! -r "$log_file" ]]; then
  printf 'Error: not a readable regular file: %s\n' "$log_file" >&2
  exit 1
fi

error_count=$(grep -Eic 'error|fatal' -- "$log_file" || true)
warning_count=$(grep -Eic 'warn(ing)?' -- "$log_file" || true)

printf 'File: %s\nErrors/fatals: %s\nWarnings: %s\n' \
  "$log_file" "$error_count" "$warning_count"

printf '\nMatching lines:\n'
grep -Ein 'error|fatal|warn(ing)?' -- "$log_file" || true
