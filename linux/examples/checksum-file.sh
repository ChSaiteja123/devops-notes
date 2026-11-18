#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  printf 'Usage: %s <readable-file>\n' "$0" >&2
  exit 2
fi

file=$1
if [[ ! -f "$file" || ! -r "$file" ]]; then
  printf 'Error: expected a readable regular file: %s\n' "$file" >&2
  exit 1
fi

if command -v sha256sum >/dev/null 2>&1; then
  sha256sum -- "$file"
elif command -v shasum >/dev/null 2>&1; then
  shasum -a 256 -- "$file"
else
  printf 'Error: install sha256sum or shasum to calculate a SHA-256 checksum.\n' >&2
  exit 127
fi
