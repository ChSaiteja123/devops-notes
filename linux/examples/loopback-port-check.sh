#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || ! "$1" =~ ^[0-9]{1,5}$ ]] || (( 10#$1 < 1 || 10#$1 > 65535 )); then
  printf 'Usage: %s <localhost-port: 1-65535>\n' "$0" >&2
  exit 2
fi
if ! command -v nc >/dev/null 2>&1; then
  printf 'Error: nc (netcat) is required.\n' >&2
  exit 127
fi

if nc -z -w 2 127.0.0.1 "$1"; then
  printf 'Port %s accepts loopback connections.\n' "$1"
else
  printf 'Port %s is closed or unavailable on loopback.\n' "$1" >&2
  exit 1
fi
