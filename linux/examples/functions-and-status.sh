#!/usr/bin/env bash
set -euo pipefail

is_positive_integer() {
  [[ "$1" =~ ^[0-9]+$ ]] && (( 10#$1 > 0 ))
}

if [[ $# -ne 1 ]]; then
  printf 'Usage: %s <positive-integer>\n' "$0" >&2
  exit 2
fi

if is_positive_integer "$1"; then
  printf 'Valid positive integer: %s\n' "$1"
else
  printf 'Error: expected a positive integer.\n' >&2
  exit 2
fi
