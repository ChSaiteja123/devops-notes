#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
test_dir=$(mktemp -d "${TMPDIR:-/tmp}/devops-shell-tests.XXXXXX")
trap 'rm -rf -- "$test_dir"' EXIT

summary=$(bash "$script_dir/log-summary.sh" "$script_dir/sample.log")
grep -q 'Errors/fatals: 1' <<<"$summary"
grep -q 'Warnings: 1' <<<"$summary"

printf 'one\n' > "$test_dir/input.txt"
backup_dir="$test_dir/backups"
mkdir "$backup_dir"
backup_output=$(bash "$script_dir/backup-file.sh" "$test_dir/input.txt" "$backup_dir")
backup_path=${backup_output#Created backup: }
[[ -f "$backup_path" ]]
cmp -s "$test_dir/input.txt" "$backup_path"

checksum_output=$(bash "$script_dir/checksum-file.sh" "$test_dir/input.txt")
[[ "$checksum_output" =~ ^[0-9a-fA-F]{64}[[:space:]] ]]

report_output=$(bash "$script_dir/directory-report.sh" "$test_dir")
grep -q 'Directory:' <<<"$report_output"
grep -q 'Total size:' <<<"$report_output"

argument_output=$(bash "$script_dir/argument-basics.sh" 'two words' example)
grep -q 'Argument 1: two words' <<<"$argument_output"
grep -q 'Argument 2: example' <<<"$argument_output"

[[ "$(bash "$script_dir/arithmetic.sh" 24 6 | grep '^Integer quotient:')" == 'Integer quotient: 4' ]]
[[ "$(bash "$script_dir/file-line-count.sh" "$script_dir/sample.log")" == 'Lines: 4' ]]
[[ "$(bash "$script_dir/string-operations.sh" Lab | grep '^Uppercase:')" == 'Uppercase: LAB' ]]

printf 'name,value\nalpha,1\nbeta,2\n' > "$test_dir/data.csv"
grep -q 'Data rows: 2' < <(bash "$script_dir/csv-summary.sh" "$test_dir/data.csv")

printf 'port = 8080\n' > "$test_dir/app.ini"
[[ "$(bash "$script_dir/ini-read.sh" "$test_dir/app.ini" port)" == '8080' ]]

archive_path="$test_dir/practice.tar.gz"
bash "$script_dir/archive-files.sh" "$archive_path" "$script_dir/sample.log" >/dev/null
tar -tzf "$archive_path" >/dev/null

workspace_output=$(bash "$script_dir/temporary-workspace.sh")
workspace_path=$(sed -n 's/^Workspace: //p' <<<"$workspace_output")
[[ -n "$workspace_path" && ! -e "$workspace_path" ]]

grep -q 'Errors/fatals: 1' < <(bash "$script_dir/log-level-count.sh" "$script_dir/sample.log")

if bash "$script_dir/log-summary.sh" "$test_dir/missing.log" >/dev/null 2>&1; then
  printf 'Expected missing input file to fail.\n' >&2
  exit 1
fi

printf 'PASS: log, backup, checksum, directory, arguments, arithmetic, file, CSV, INI, archive, temporary cleanup, and validation examples.\n'
