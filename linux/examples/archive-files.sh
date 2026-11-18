#!/usr/bin/env bash
set -euo pipefail

if (( $# < 2 )); then
  printf 'Usage: %s <new-archive.tar.gz> <readable-file> [readable-file ...]\n' "$0" >&2
  exit 2
fi

archive=$1
shift
archive_dir=$(dirname -- "$archive")
if [[ ! -d "$archive_dir" || ! -w "$archive_dir" || -e "$archive" ]]; then
  printf 'Error: archive parent must exist and be writable; archive must not already exist.\n' >&2
  exit 2
fi
for source in "$@"; do
  if [[ ! -f "$source" || ! -r "$source" ]]; then
    printf 'Error: input must be a readable regular file: %s\n' "$source" >&2
    exit 2
  fi
  if [[ "$source" -ef "$archive" ]]; then
    printf 'Error: archive cannot also be an input file.\n' >&2
    exit 2
  fi
done

tar -czf "$archive" -- "$@"
printf 'Created archive: %s\n' "$archive"
