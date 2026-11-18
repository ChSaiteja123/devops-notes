#!/usr/bin/env bash
set -euo pipefail

printf 'User: %s\n' "$(id -un)"
printf 'Shell: %s\n' "${SHELL:-unknown}"
printf 'Kernel: %s\n' "$(uname -sr)"
printf 'Working directory: %s\n' "$PWD"

if [[ -r /etc/os-release ]]; then
  . /etc/os-release
  printf 'Operating system: %s\n' "${PRETTY_NAME:-unknown}"
else
  printf 'Operating system: release information unavailable\n'
fi
