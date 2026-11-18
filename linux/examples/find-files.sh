#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || ! -d "$1" || ! -r "$1" ]]; then
  printf 'Usage: %s <readable-directory>\n' "$0" >&2
  exit 2
fi

find "$1" -maxdepth 2 -type f -print | sort
