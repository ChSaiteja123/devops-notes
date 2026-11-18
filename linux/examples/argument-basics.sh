#!/usr/bin/env bash
set -euo pipefail

printf 'Argument count: %s\n' "$#"
index=1
for argument in "$@"; do
  printf 'Argument %s: %s\n' "$index" "$argument"
  ((index += 1))
done
