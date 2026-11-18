#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || ! -f "$1" || ! -r "$1" ]]; then
  printf 'Usage: %s <readable-json-file>\n' "$0" >&2
  exit 2
fi
if ! command -v jq >/dev/null 2>&1; then
  printf 'Error: jq is required (for example, install it with your OS package manager).\n' >&2
  exit 127
fi

jq empty "$1"
printf 'Valid JSON: %s\n' "$1"
