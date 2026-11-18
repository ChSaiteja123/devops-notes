#!/usr/bin/env bash
set -euo pipefail

port=${1:-8080}
if [[ ! "$port" =~ ^[0-9]+$ ]] || (( port < 1 || port > 65535 )); then
  printf 'Usage: %s [localhost-port: 1-65535]\n' "$0" >&2
  exit 2
fi

if ! command -v curl >/dev/null 2>&1; then
  printf 'Error: curl is required.\n' >&2
  exit 127
fi

url="http://127.0.0.1:${port}/health"
if curl --fail --silent --show-error --max-time 3 "$url"; then
  printf 'Health check succeeded: %s\n' "$url"
else
  status=$?
  printf 'Health check failed for loopback service: %s\n' "$url" >&2
  exit "$status"
fi
