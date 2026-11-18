#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  printf 'Usage: %s <existing-directory>\n' "$0" >&2
  exit 2
fi

directory=$1
if [[ ! -d "$directory" || ! -r "$directory" || ! -x "$directory" ]]; then
  printf 'Error: expected a readable and searchable directory: %s\n' "$directory" >&2
  exit 1
fi

if ! command -v du >/dev/null 2>&1; then
  printf 'Error: du is required.\n' >&2
  exit 127
fi

printf 'Directory: %s\n' "$directory"
printf 'Total size: '
du -sh -- "$directory" | cut -f1

printf '\nLargest immediate entries:\n'
find "$directory" -mindepth 1 -maxdepth 1 -print0 |
  while IFS= read -r -d '' entry; do
    du -sh -- "$entry"
  done |
  sort -h |
  tail -n 10
