#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || ! -f "$1" || ! -r "$1" ]]; then
  printf 'Usage: %s <readable-log-file>\n' "$0" >&2
  exit 2
fi

awk '
  /(^|[^[:alnum:]_])([Ee][Rr][Rr][Oo][Rr]|[Ff][Aa][Tt][Aa][Ll])([^[:alnum:]_]|$)/ { errors++ }
  /(^|[^[:alnum:]_])([Ww][Aa][Rr][Nn]|[Ww][Aa][Rr][Nn][Ii][Nn][Gg])([^[:alnum:]_]|$)/ { warnings++ }
  END { printf "Errors/fatals: %d\nWarnings: %d\n", errors, warnings }
' "$1"
