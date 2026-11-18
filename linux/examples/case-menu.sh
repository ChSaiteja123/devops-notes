#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  printf 'Usage: %s <start|stop|status>\n' "$0" >&2
  exit 2
fi

case "$1" in
  start) printf 'Selected action: start (no service is changed).\n' ;;
  stop) printf 'Selected action: stop (no service is changed).\n' ;;
  status) printf 'Selected action: status (this is a menu exercise).\n' ;;
  *) printf 'Error: choose start, stop, or status.\n' >&2; exit 2 ;;
esac
