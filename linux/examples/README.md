# Linux and shell scripting examples

Thirty-one standalone Bash scripts demonstrate safe command-line patterns, file inspection, host reporting, and local DevOps workflows. They are intended for Linux or WSL; some utilities differ across distributions. Scripts do not require executable bits when invoked with `bash`.

## Files, concepts, inputs, and outputs

| Script | What / why | Run | Input / prerequisites | Output / effect |
|---|---|---|---|---|
| `system-info.sh` | Reports basic shell and operating-system facts. | `bash system-info.sh` | Linux/WSL; `/etc/os-release` is optional. | Read-only diagnostic text. |
| `log-summary.sh` | Counts and lists warning/error lines in a log. | `bash log-summary.sh sample.log` | One readable file; inspect sensitive logs before sharing output. | Matching counts and line numbers. |
| `service-health.sh` | Checks a `/health` endpoint on loopback. | `bash service-health.sh 8080` | Optional valid local port; `curl` and a local HTTP service. | HTTP response or clear nonzero failure. Never targets a remote host. |
| `backup-file.sh` | Copies one file to a timestamped backup without overwriting. | `mkdir -p ./backups; bash backup-file.sh sample.log ./backups` | Readable source and existing writable destination directory. | One timestamped copy; source is unchanged. |
| `checksum-file.sh` | Calculates SHA-256 for one file. | `bash checksum-file.sh sample.log` | Readable file; `sha256sum` or `shasum`. | Digest and input path. |
| `directory-report.sh` | Reports directory size and largest immediate entries. | `bash directory-report.sh .` | Readable/searchable directory; standard `find`, `du`, `sort`, `tail`. | Read-only size report. |
| `permission-lab.sh` | Demonstrates file modes in a temporary directory. | `bash permission-lab.sh` | Linux/WSL; `mktemp`, `stat`, and `chmod`. | Shows permissions, then removes only its private temporary directory. |
| `test-examples.sh` | Runs assertions for the log, backup, checksum, and size-report scripts. | `bash test-examples.sh` | Bash and standard test utilities. | PASS and exit status 0, or a failing assertion. |
| `argument-basics.sh` | Shows argument count, ordering, and safe quoting. | `bash argument-basics.sh "two words" example` | Any arguments; no external tools. | Prints each argument as one value. |
| `arithmetic.sh` | Demonstrates validated integer arithmetic and division. | `bash arithmetic.sh 24 6` | Two integers; divisor cannot be zero. | Sum, difference, product, integer quotient. |
| `read-input.sh` | Practices interactive input and allowlist validation. | `bash read-input.sh` | Interactive terminal. | Echoes an accepted, restricted label; no files are changed. |
| `case-menu.sh` | Demonstrates a `case` command selector. | `bash case-menu.sh status` | One of `start`, `stop`, `status`. | Prints selection only; it does not operate a service. |
| `arrays-and-loops.sh` | Iterates through a Bash array using indexes. | `bash arrays-and-loops.sh` | Bash; no input. | Prints three example service labels. |
| `functions-and-status.sh` | Uses a function to validate a positive integer. | `bash functions-and-status.sh 42` | One positive integer. | Validation result and meaningful exit status. |
| `string-operations.sh` | Demonstrates string length and case conversion. | `bash string-operations.sh "DevOps Lab"` | One non-empty argument; Bash 4+. | Original, length, uppercase, and lowercase forms. |
| `file-line-count.sh` | Counts lines in a text file. | `bash file-line-count.sh sample.log` | One readable file. | Line count; input remains unchanged. |
| `csv-summary.sh` | Counts non-empty data rows after a header. | `bash csv-summary.sh data.csv` | Simple CSV with a header; quoted commas are not parsed as CSV syntax. | Header and row count; does not modify input. |
| `json-validate.sh` | Validates JSON syntax. | `bash json-validate.sh document.json` | Readable JSON file and `jq`. | Validity confirmation or parser error. |
| `ini-read.sh` | Looks up a key in simple `key=value` configuration. | `bash ini-read.sh app.ini port` | Readable file and identifier-like key; comments and sections are ignored. | First matching value; nonzero if absent. Does not source/evaluate the file. |
| `find-files.sh` | Lists regular files up to two directory levels deep. | `bash find-files.sh ./examples` | Existing readable directory. | Read-only sorted path list. |
| `disk-usage-report.sh` | Reports filesystem capacity for a path. | `bash disk-usage-report.sh .` | Existing path and `df`. | Read-only filesystem usage. |
| `memory-report.sh` | Reports memory using `free` or `/proc/meminfo`. | `bash memory-report.sh` | Linux/WSL; either `free` or readable `/proc/meminfo`. | Read-only memory summary. |
| `process-report.sh` | Filters a process listing by a safe name fragment. | `bash process-report.sh bash` | 1–64 letters, digits, dot, underscore, or hyphen; `ps` and `awk`. | Matching PID/command/state/elapsed-time rows. |
| `loopback-port-check.sh` | Checks whether a TCP port accepts local connections. | `bash loopback-port-check.sh 8080` | Valid port and `nc`; no remote address can be supplied. | Open/closed result and status. |
| `archive-files.sh` | Creates a compressed archive from explicitly named regular files. | `bash archive-files.sh ./practice.tar.gz sample.log` | New output path whose parent exists; one or more readable files; `tar`. | Creates one new archive; refuses overwrite and does not remove inputs. |
| `date-format.sh` | Formats current time or a supplied date expression as UTC. | `bash date-format.sh "2026-01-15 10:00"` | Optional GNU `date` expression. | UTC ISO-8601 timestamp; no system clock changes. |
| `permission-report.sh` | Inspects permissions and ownership of one path. | `bash permission-report.sh sample.log` | Existing path; GNU `stat`. | Read-only mode, owner, and group report. |
| `git-summary.sh` | Shows concise Git worktree status. | `bash git-summary.sh .` | Git repository and Git CLI. | Read-only branch and change summary. |
| `docker-summary.sh` | Lists running Docker containers. | `bash docker-summary.sh` | Docker CLI and daemon access. | Read-only container names, images, status, and ports. |
| `log-level-count.sh` | Counts error/fatal and warning lines without printing log contents. | `bash log-level-count.sh sample.log` | One readable log file. | Two counts only; no matching lines or secret values are emitted. |
| `temporary-workspace.sh` | Demonstrates temporary files and exit-trap cleanup. | `bash temporary-workspace.sh` | Bash and `mktemp`. | Creates a unique temporary directory and removes only that directory on exit. |
| `sample.log` | Synthetic, harmless log data for the log examples. | `bash log-summary.sh sample.log` | No external tools. | Predictable one error and one warning match. |

## Suggested learning path

1. Learn parameters, arrays, loops, functions, arithmetic, input validation, strings, and `case`.
2. Practice files and text with line counts, INI lookup, CSV row counts, JSON validation, checksums, and log filtering.
3. Use directory, disk, memory, process, permission, and Git reports to inspect state without changing it.
4. Run the loopback health/port examples against the Docker example in `../../docker/examples`; observe both success and failure.
5. Practice backup and archive creation with copies of sample data, then verify using `cmp`, `tar -tzf`, and `checksum-file.sh`.
6. Run the automated checks: `bash test-examples.sh`.

## Safety and compatibility

These are teaching examples, not production runbooks. Review paths before using them with real data. `backup-file.sh` and `archive-files.sh` create persistent outputs at paths you explicitly choose. `permission-lab.sh`, `test-examples.sh`, and `temporary-workspace.sh` create temporary content and remove only their own uniquely created temporary directories. The scripts do not install packages, change services, alter permissions on supplied paths, or contact remote hosts.

Use `bash <script>` on Linux or WSL. `read-input.sh` needs a terminal. Some examples require optional tools (`jq`, `nc`, Docker, Git, GNU `date`/`stat`). Quoted variables and argument checks are intentional; do not remove them when adapting the examples.
