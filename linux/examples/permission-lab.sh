#!/usr/bin/env bash
set -euo pipefail

if [[ "$(uname -s)" != Linux* ]]; then
  printf 'Run this permissions exercise in Linux or WSL; this shell does not expose Linux mode bits.\n' >&2
  exit 2
fi

lab_dir=$(mktemp -d "${TMPDIR:-/tmp}/devops-permissions.XXXXXX")
trap 'rm -rf -- "$lab_dir"' EXIT

touch "$lab_dir/practice.txt"
chmod 600 "$lab_dir/practice.txt"
before_mode=$(stat -c '%a' "$lab_dir/practice.txt")
printf 'Before: %s\n' "$before_mode"
if [[ "$before_mode" != 600 ]]; then
  printf 'Error: expected mode 600, got %s\n' "$before_mode" >&2
  exit 1
fi

chmod 640 "$lab_dir/practice.txt"
after_mode=$(stat -c '%a' "$lab_dir/practice.txt")
printf 'After:  %s\n' "$after_mode"
if [[ "$after_mode" != 640 ]]; then
  printf 'Error: expected mode 640, got %s\n' "$after_mode" >&2
  exit 1
fi
