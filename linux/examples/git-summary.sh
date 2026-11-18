#!/usr/bin/env bash
set -euo pipefail

repo=${1:-.}
if ! git -C "$repo" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  printf 'Error: not a Git working tree: %s\n' "$repo" >&2
  exit 2
fi

git -C "$repo" status --short --branch
