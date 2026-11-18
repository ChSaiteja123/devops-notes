#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
  printf 'Usage: %s <source-file> <existing-backup-directory>\n' "$0" >&2
  exit 2
fi

source_file=$1
backup_dir=$2

if [[ ! -f "$source_file" || ! -r "$source_file" ]]; then
  printf 'Error: source must be a readable regular file: %s\n' "$source_file" >&2
  exit 1
fi
if [[ ! -d "$backup_dir" || ! -w "$backup_dir" ]]; then
  printf 'Error: backup destination must be an existing writable directory: %s\n' "$backup_dir" >&2
  exit 1
fi

timestamp=$(date -u +%Y%m%dT%H%M%SZ)
backup_path="${backup_dir%/}/$(basename -- "$source_file").${timestamp}.bak"
if [[ -e "$backup_path" ]]; then
  printf 'Error: refusing to overwrite existing backup: %s\n' "$backup_path" >&2
  exit 1
fi

cp -p -- "$source_file" "$backup_path"
printf 'Created backup: %s\n' "$backup_path"
