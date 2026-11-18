#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || -z "$1" ]]; then
  printf 'Usage: %s <non-empty-text>\n' "$0" >&2
  exit 2
fi

text=$1
printf 'Original: %s\n' "$text"
printf 'Length: %s\n' "${#text}"
printf 'Uppercase: %s\n' "${text^^}"
printf 'Lowercase: %s\n' "${text,,}"
