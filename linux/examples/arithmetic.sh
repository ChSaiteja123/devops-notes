#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 || ! "$1" =~ ^-?(0|[1-9][0-9]*)$ || ! "$2" =~ ^-?(0|[1-9][0-9]*)$ ]]; then
  printf 'Usage: %s <integer> <integer>\n' "$0" >&2
  exit 2
fi

left=$1
right=$2
if (( right == 0 )); then
  printf 'Error: division by zero is not allowed.\n' >&2
  exit 2
fi

printf 'Sum: %s\n' "$((left + right))"
printf 'Difference: %s\n' "$((left - right))"
printf 'Product: %s\n' "$((left * right))"
printf 'Integer quotient: %s\n' "$((left / right))"
