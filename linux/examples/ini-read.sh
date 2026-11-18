#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 || ! -f "$1" || ! -r "$1" || ! "$2" =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]]; then
  printf 'Usage: %s <readable-file> <key>\n' "$0" >&2
  exit 2
fi

awk -v wanted="$2" '
  /^[[:space:]]*[#;]/ || !index($0, "=") { next }
  {
    key = $0
    sub(/[[:space:]]*=.*/, "", key)
    gsub(/^[[:space:]]+|[[:space:]]+$/, "", key)
    if (key == wanted) {
      value = $0
      sub(/^[^=]*=[[:space:]]*/, "", value)
      print value
      found = 1
      exit
    }
  }
  END { if (!found) exit 1 }
' "$1"
