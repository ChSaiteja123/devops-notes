#!/usr/bin/env bash
set -euo pipefail

workspace=$(mktemp -d "${TMPDIR:-/tmp}/devops-shell-workspace.XXXXXX")
trap 'rm -rf -- "$workspace"' EXIT

printf 'temporary practice file\n' > "$workspace/notes.txt"
printf 'Workspace: %s\n' "$workspace"
printf 'Created file: '
cat "$workspace/notes.txt"
printf 'This uniquely created workspace is removed automatically when the script exits.\n'
