#!/usr/bin/env bash
set -euo pipefail

if [[ $# -eq 0 ]]; then
  date -u '+UTC ISO-8601: %Y-%m-%dT%H:%M:%SZ'
elif [[ $# -eq 1 ]]; then
  date -u -d "$1" '+UTC ISO-8601: %Y-%m-%dT%H:%M:%SZ'
else
  printf 'Usage: %s [date-expression]\n' "$0" >&2
  exit 2
fi
