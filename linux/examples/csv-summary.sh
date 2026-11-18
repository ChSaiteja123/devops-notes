#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || ! -f "$1" || ! -r "$1" ]]; then
  printf 'Usage: %s <readable-simple-csv-file>\n' "$0" >&2
  exit 2
fi

awk '
  NR == 1 { header = $0; next }
  NF { rows++ }
  END {
    printf "Header: %s\nData rows: %d\n", header, rows
  }
' "$1"
