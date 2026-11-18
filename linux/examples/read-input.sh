#!/usr/bin/env bash
set -euo pipefail

if [[ ! -t 0 ]]; then
  printf 'Run interactively to practice read and input validation.\n' >&2
  exit 2
fi

read -r -p 'Enter a short label (1-40 characters): ' label
label_pattern='^[[:alnum:] _.-]{1,40}$'
if [[ ! "$label" =~ $label_pattern ]]; then
  printf 'Use 1-40 letters, digits, spaces, dots, underscores, or hyphens.\n' >&2
  exit 2
fi
printf 'Accepted label: %s\n' "$label"
