#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || ! -e "$1" ]]; then
  printf 'Usage: %s <existing-file-or-directory>\n' "$0" >&2
  exit 2
fi

stat -c 'Path: %n%nPermissions: %A (%a)%nOwner: %U:%G' -- "$1"
