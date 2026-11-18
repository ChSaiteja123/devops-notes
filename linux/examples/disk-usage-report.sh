#!/usr/bin/env bash
set -euo pipefail

path=${1:-.}
if [[ ! -e "$path" ]]; then
  printf 'Error: path does not exist: %s\n' "$path" >&2
  exit 2
fi

df -h -- "$path"
