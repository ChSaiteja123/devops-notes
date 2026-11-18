#!/usr/bin/env bash
set -euo pipefail

if command -v free >/dev/null 2>&1; then
  free -h
elif [[ -r /proc/meminfo ]]; then
  sed -n '1,6p' /proc/meminfo
else
  printf 'Error: neither free nor /proc/meminfo is available.\n' >&2
  exit 1
fi
