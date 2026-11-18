#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || ! "$1" =~ ^[[:alnum:]_.-]{1,64}$ ]]; then
  printf 'Usage: %s <process-name-fragment>\n' "$0" >&2
  exit 2
fi

ps -eo pid=,comm=,stat=,etime= | awk -v fragment="$1" 'index($2, fragment) { print; found = 1 } END { if (!found) exit 1 }'
