#!/usr/bin/env bash
set -euo pipefail

services=(web cache database)
for index in "${!services[@]}"; do
  printf '%s: %s\n' "$index" "${services[$index]}"
done
