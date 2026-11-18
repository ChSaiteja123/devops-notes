#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || ! -f "$1" || ! -r "$1" ]]; then
  printf 'Usage: %s <readable-file>\n' "$0" >&2
  exit 2
fi

line_count=$(wc -l < "$1")
printf 'Lines: %s\n' "$line_count"
