# Ansible local examples

These examples use Ansible's local connection. The file examples only create or inspect files below `/tmp/devops-ansible-lab`; service/package audits and host reports are read-only. Docker Compose playbooks explicitly start or stop individual local services on loopback. `08-package-install.yml` installs a small, explicit package list on the selected local Linux host and requires privilege escalation. `09-vault-secret.yml` reads only an encrypted, locally created practice file and never displays its value.

Run commands from this directory. Install `ansible-core` in a virtual environment or use an approved local installation.

## Learning path

There are **50 numbered playbooks**. Most are local/read-only or write only inside `/tmp/devops-ansible-lab`; the package installation and Docker service lifecycle examples are clearly called out because they change local machine/container state.

1. **Targeting:** inspect `inventory.ini` and run the ping playbook.
2. **Idempotence:** run the local file playbook twice; compare the first and second run summaries.
3. **Templating:** change `app_port`, inspect the rendered file, then rerun with the same value to see the handler stay quiet.
4. **Inspection:** run the read-only service and package audits; compare results across Linux distributions.
5. **Service lifecycle:** install the `community.docker` collection, start one loopback-only Compose service, verify it, then run its paired stop playbook.
6. **Packages:** review the allowlisted package playbook and dry-run it on a disposable Debian/RedHat lab before an authorized installation.
7. **Secrets:** encrypt a throwaway value with Ansible Vault, run the no-log validation playbook, and practice changing the vault password.
8. **Automation skills:** practice facts, line editing, archiving, unarchiving, assertions, URI checks, and idempotent file management.
9. **Safe operations:** run `--syntax-check`, `--list-tasks`, and `--check --diff` before adapting tasks to another machine.
10. **Playbook patterns:** examples `26`–`50` practice assertions, variables, loops, blocks, tags, registered results, file inspection, templating, and bounded local service checks.

Playbooks `26`–`50` use the existing `local` inventory target. Review each file before running it: file-writing exercises stay under `/tmp/devops-ansible-lab`, and service checks require only the explicitly documented local demo service. These examples do not target remote hosts or install packages.

## Files and concepts

| File | What | Why | Use | Input / prerequisites | Output |
|---|---|---|---|---|---|
| `ansible.cfg` | Project-local Ansible settings, including the inventory path. | Makes the examples predictable without changing global Ansible configuration. | Ansible loads it when run from this directory. | Ansible installed; run commands from this folder. | Commands use `inventory.ini` and automatic Python interpreter discovery. |
| `inventory.ini` | Defines one host alias, `local`, mapped to localhost using a local connection. | Limits practice to the current machine and avoids SSH credentials. | `ansible-inventory --graph` | Local Ansible installation. | Inventory graph containing only the local target. |
| `playbooks/01-ping.yml` | Runs Ansible's ping module against the local alias. | Checks that Ansible can execute a module on its selected target. | `ansible-playbook playbooks/01-ping.yml` | The project inventory and a usable local Python interpreter. | A successful module result with `ping: pong`; it does not send an ICMP network ping. |
| `playbooks/02-local-file.yml` | Ensures a directory and marker file exist with explicit permissions. | Demonstrates declarative, repeatable file management. | `ansible-playbook playbooks/02-local-file.yml`; run it a second time to see idempotence. | Local alias; write permission for `/tmp/devops-ansible-lab`. | `/tmp/devops-ansible-lab/hello.txt` containing a harmless marker and mode `0644`. |
| `playbooks/03-template-handler.yml` | Renders a template to a local config file and notifies a handler when content changes. | Demonstrates variables, templates, change detection, and handlers without restarting a real service. | `ansible-playbook playbooks/03-template-handler.yml -e app_port=8081` | Local alias; `app_port` defaults to 8080 and must be an integer from 1 to 65535. | `/tmp/devops-ansible-lab/app.conf`; a debug handler runs only when the rendered content changes. |
| `playbooks/04-service-audit.yml` | Uses `service_facts` and reports selected installed service states. | Teaches service discovery without starting, stopping, enabling, or restarting host services. | `ansible-playbook playbooks/04-service-audit.yml` | Local connection; service facts depend on the target OS/service manager. | Read-only task output for matching services present on the host. |
| `playbooks/05-package-audit.yml` | Uses `package_facts` to check a short list of installed packages. | Shows how to inspect host state before deciding whether configuration is needed. | `ansible-playbook playbooks/05-package-audit.yml` | Local connection; package manager support and permissions to query package facts. | Read-only messages for packages found; no packages are installed or removed. |
| `playbooks/06-docker-compose-service.yml` | Builds and starts the Docker example using the Compose v2 Ansible module. | Demonstrates service deployment, module-driven orchestration, and readiness waiting without changing host system services. | From this directory: `ansible-playbook playbooks/06-docker-compose-service.yml`. | Docker Engine, Docker Compose v2, `community.docker` collection, free localhost port 8080, and access to pull the Python base image. | Builds `devops-demo:local` and starts the app on `127.0.0.1:8080`; task waits up to 60 seconds. |
| `playbooks/07-stop-docker-compose-service.yml` | Stops/removes the Compose project's container and network. | Provides an explicit cleanup step for the service deployment lab. | `ansible-playbook playbooks/07-stop-docker-compose-service.yml` | Same Docker/Compose collection prerequisites; targets only the Compose project in `docker/examples`. | Demo container and project network are stopped/removed; image and source files remain. |
| `playbooks/08-package-install.yml` | Installs a fixed list of `curl`, `git`, and `python3` using the package module. | Demonstrates package management through Ansible's portable module rather than shell commands. | Inspect with `--list-tasks`, then preview with `--check --diff`; apply only on an authorized disposable host. | Local Linux host in Debian/RedHat family, package manager, network/repository access, and sudo/become authorization. | Packages are installed if absent; existing packages are left in place. This changes the host. |
| `playbooks/09-vault-secret.yml` | Loads an encrypted vault variables file and validates a throwaway value with `no_log`. | Shows encrypted-at-rest configuration and secret-safe task output. | Create/encrypt the local vault file using the steps below, then run with `--ask-vault-pass`. | Ansible Vault; local encrypted `vault/secret-vars.vault.yml`; a vault password supplied interactively or via an approved secret manager. | A generic success message; the secret itself is not printed. |
| `playbooks/10-host-facts-summary.yml` | Gathers and displays a small selected set of local host facts. | Demonstrates fact gathering without dumping all host details. | `ansible-playbook playbooks/10-host-facts-summary.yml` | Local host and supported facts. | Hostname, distribution, architecture, and processor count in task output. |
| `playbooks/11-lab-directory.yml` | Ensures a reports directory exists under the lab path. | Practices idempotent directory state and explicit permissions. | `ansible-playbook playbooks/11-lab-directory.yml` | Local write access to `/tmp/devops-ansible-lab`. | Directory exists with mode `0750`. |
| `playbooks/12-lab-config-line.yml` | Ensures one `log_level` setting exists in a lab config file. | Demonstrates idempotent line management. | Run it twice and compare changed/ok results. | Local write access to the lab path. | `/tmp/devops-ansible-lab/app.conf` includes `log_level=info`. |
| `playbooks/13-archive-lab.yml` | Creates a compressed archive of one generated sample file. | Practices bounded backup/archive creation without archiving its own output. | Run the playbook; inspect with `tar -tzf /tmp/devops-ansible-lab/reports/learning-lab.tar.gz`. | Local filesystem and write access to lab path. | `/tmp/devops-ansible-lab/reports/learning-lab.tar.gz`. |
| `playbooks/14-unarchive-lab.yml` | Extracts the lab archive into a separate lab subdirectory. | Demonstrates safe extraction into a dedicated destination. | Run after `13-archive-lab.yml`. | Existing archive at the declared lab path. | Extracted practice files below `/tmp/devops-ansible-lab/extracted`. |
| `playbooks/15-local-report.yml` | Writes selected host facts to a lab report file. | Practices templated copy content and safe output scoping. | `ansible-playbook playbooks/15-local-report.yml` | Local host facts and write access to lab path. | `/tmp/devops-ansible-lab/reports/host.txt`; no remote data is collected. |
| `playbooks/16-local-health-check.yml` | GETs the existing demo `/health` endpoint on loopback port 8080. | Practices HTTP checks and assertions without targeting a remote host. | Start `docker/examples` first, then run the playbook. | `curl` not needed; `ansible.builtin.uri`; local service running at port 8080. | Successful status assertion or an explicit task failure if service is unavailable. |
| `playbooks/17-wait-local-port.yml` | Checks loopback port 8080 with a two-second timeout. | Demonstrates bounded readiness checks without changing service state. | `ansible-playbook playbooks/17-wait-local-port.yml` | Local TCP stack; service may be stopped or running. | Prints the connection state or timeout message without failing when the port is closed. |
| `playbooks/18-nginx-compose-up.yml` | Starts the Nginx service under `docker/services/nginx`. | Practices deploying a static web server as a Compose service. | Run from this folder after installing `community.docker`. | Docker Engine, Compose v2, collection, free host port 8082. | Nginx serves the sample page on `127.0.0.1:8082`. |
| `playbooks/19-nginx-compose-down.yml` | Stops/removes the Nginx Compose project containers/network. | Pairs deployment with explicit cleanup. | Run after playbook 18. | Same Docker prerequisites. | Nginx container/network removed; image and files remain. |
| `playbooks/20-django-compose-up.yml` | Builds and starts the Django example. | Practices Python web app container deployment. | Run after installing `community.docker`. | Docker Engine, Compose v2, collection, ability to pull Python image, free port 8001. | Django learning app responds on `127.0.0.1:8001`. |
| `playbooks/21-django-compose-down.yml` | Stops/removes the Django Compose project. | Cleans up the local app after testing. | Run after playbook 20. | Same Docker prerequisites. | Django container/network removed. |
| `playbooks/22-redis-compose-up.yml` | Starts the disposable Redis cache. | Practices deploying and waiting for a data service. | Run after installing `community.docker`. | Docker prerequisites and free loopback port 6379. | Redis responds on localhost; persistence is disabled. |
| `playbooks/23-redis-compose-down.yml` | Stops/removes the Redis Compose project. | Prevents a local service from being left running. | Run after playbook 22. | Same Docker prerequisites. | Redis container/network removed; cache data is discarded. |
| `playbooks/24-postgres-compose-up.yml` | Starts the disposable PostgreSQL database. | Practices database container readiness and local-only port publishing. | Run after installing `community.docker`. | Docker prerequisites and free loopback port 5433. | PostgreSQL accepts local practice connections on `127.0.0.1:5433`. |
| `playbooks/25-postgres-compose-down.yml` | Stops/removes PostgreSQL service and its disposable database data. | Demonstrates cleanup and explicit ephemeral-data lifecycle. | Run after playbook 24. | Same Docker prerequisites. | PostgreSQL container/network removed; test database data is not retained. |
| `.gitignore` | Ignores unencrypted local vault inputs, vault password files, and retry files. | Reduces the chance of committing plaintext credentials. | Keep at this example root; still inspect `git status` and staged changes. | Git. | Matching local files ignored; encrypted files can be reviewed and committed intentionally. |
| `vault/secret-vars.example.yml` | Template containing only an obvious placeholder value. | Demonstrates the variables file shape without providing a real secret. | Copy to `vault/secret-vars.yml`, replace with a throwaway lab value, then encrypt it as shown below. | Do not put an actual credential in the example file or commit the unencrypted copy. | A local source file ready to encrypt; it is not consumed directly by the playbook. |
| `templates/app.conf.j2` | Jinja template for the example application configuration. | Keeps variable-driven configuration separate from the playbook. | Rendered by `03-template-handler.yml`; edit the template to observe handler behavior. | `app_name` and validated `app_port` variables from the playbook. | A rendered `app.conf` with the selected application name and port. |

## Additional local practice playbooks (26–50)

| Playbook | Practice |
|---|---|
| `playbooks/26-assert-inputs.yml` | Validate a local port value with assertions. |
| `playbooks/27-set-fact-summary.yml` | Build and display a fact for a learning summary. |
| `playbooks/28-loop-create-lab-files.yml` | Create scoped marker files with a loop. |
| `playbooks/29-conditional-task.yml` | Gate a harmless task on an explicit boolean. |
| `playbooks/30-block-rescue.yml` | Handle a deliberate assertion failure with `rescue` and `always`. |
| `playbooks/31-task-tags.yml` | Select a task group by tag. |
| `playbooks/32-register-stat.yml` | Register and inspect file metadata. |
| `playbooks/33-check-mode-preview.yml` | Preview a lab-only file update in check mode. |
| `playbooks/34-lineinfile-idempotent.yml` | Keep one configuration line idempotently. |
| `playbooks/35-file-permissions.yml` | Create a lab marker with explicit permissions. |
| `playbooks/36-find-lab-files.yml` | Search only within the lab directory. |
| `playbooks/37-create-archive.yml` | Archive one file inside the lab directory. |
| `playbooks/38-extract-archive.yml` | Extract that archive to a separate lab directory. |
| `playbooks/39-local-http-check.yml` | Check the demo health endpoint on loopback. |
| `playbooks/40-wait-local-port.yml` | Wait briefly for the local demo port. |
| `playbooks/41-template-local-config.yml` | Render the supplied Jinja template locally. |
| `playbooks/42-assert-local-file.yml` | Require the marker from playbook 02. |
| `playbooks/43-merge-dictionaries.yml` | Combine non-sensitive settings dictionaries. |
| `playbooks/44-read-only-package-facts.yml` | Inspect selected installed package facts. |
| `playbooks/45-read-only-service-facts.yml` | Inspect selected service facts without changing services. |
| `playbooks/46-selected-host-facts.yml` | Display a small selection of gathered host facts. |
| `playbooks/47-file-checksum.yml` | Calculate a checksum for the lab marker. |
| `playbooks/48-copy-backup.yml` | Preserve a prior lab file copy before replacement. |
| `playbooks/49-loop-assertions.yml` | Validate a list of supported learning modes. |
| `playbooks/50-lab-summary-report.yml` | Write fixed learning metadata under the lab directory. |

## Run and inspect

```bash
ansible-inventory --graph
ansible-playbook playbooks/01-ping.yml --syntax-check
ansible-playbook playbooks/01-ping.yml
ansible-playbook playbooks/02-local-file.yml --check --diff
ansible-playbook playbooks/02-local-file.yml
ansible-playbook playbooks/03-template-handler.yml -e app_port=8081
ansible-playbook playbooks/04-service-audit.yml
ansible-playbook playbooks/05-package-audit.yml
ansible-playbook playbooks/10-host-facts-summary.yml
ansible-playbook playbooks/11-lab-directory.yml
ansible-playbook playbooks/12-lab-config-line.yml
ansible-playbook playbooks/13-archive-lab.yml
ansible-playbook playbooks/14-unarchive-lab.yml
ansible-playbook playbooks/15-local-report.yml
ansible-playbook playbooks/17-wait-local-port.yml
ansible-playbook playbooks/26-assert-inputs.yml --syntax-check
ansible-playbook playbooks/26-assert-inputs.yml --list-tasks
ansible-playbook playbooks/27-set-fact-summary.yml
```

### Package installation lab

This playbook changes the local host and uses privilege escalation. First inspect the target and proposed tasks; then run only on a disposable or explicitly approved Debian/RedHat Linux machine:

```bash
ansible-playbook playbooks/08-package-install.yml --list-tasks
ansible-playbook playbooks/08-package-install.yml --check --diff --ask-become-pass
ansible-playbook playbooks/08-package-install.yml --ask-become-pass
```

Check mode is not a guarantee that package-manager behavior will be fully predicted. Do not use this sample against a production host.

### Ansible Vault lab

Use only a throwaway value; do not use a production credential:

```bash
cp vault/secret-vars.example.yml vault/secret-vars.yml
# Edit the local file and replace the placeholder with a disposable value.
ansible-vault encrypt vault/secret-vars.yml --output vault/secret-vars.vault.yml
ansible-playbook playbooks/09-vault-secret.yml --ask-vault-pass
```

The plaintext input is ignored by Git. After verifying the encrypted copy, securely remove the plaintext file. Do not store a vault password beside the encrypted file or in source control. For automation, use an approved secret manager or CI secret store. The playbook sets `no_log` on validation and never displays the value.

For the optional Docker service lifecycle lab:

```bash
ansible-galaxy collection install community.docker
ansible-playbook playbooks/06-docker-compose-service.yml
curl http://127.0.0.1:8080/health
ansible-playbook playbooks/07-stop-docker-compose-service.yml
```

Individual service playbooks follow a paired naming pattern, for example:

```bash
ansible-playbook playbooks/18-nginx-compose-up.yml
curl http://127.0.0.1:8082/health
ansible-playbook playbooks/19-nginx-compose-down.yml
```

Equivalent pairs are provided for Django (`20`/`21`), Redis (`22`/`23`), and PostgreSQL (`24`/`25`). Start one service at a time; each has its own port and project. Check the corresponding [Docker service guide](../../docker/services/README.md) for credentials, data-retention, and service-specific notes.

## Practice challenges

- Add a harmless variable to the template, render it, and confirm a second unchanged run reports no change.
- Add one service name to the read-only audit's allowlist and explain what the service's reported state means.
- Start the Compose service twice and compare Ansible's changed/ok task results; then stop it and verify port 8080 is no longer serving the app.
- Run playbooks 11–15 in order; inspect the archive listing and report output before changing any paths.
- Start one Docker-backed service, run its paired stop playbook, and confirm the port is no longer listening.
- Extend the package allowlist only after checking the package name and target OS; preview first and explain why `state: present` is idempotent.
- Change the throwaway vault value, re-encrypt it, run the playbook, and confirm neither successful nor failed output reveals the value.
- Make the file playbook use a variable for its marker content and verify the resulting diff before applying.
- Run `--list-tasks` and describe every task before execution.

## Safety and troubleshooting

The file playbooks write only under `/tmp/devops-ansible-lab`. The audit playbooks are read-only, but results vary by distribution and package manager. Docker Compose playbooks start local containers and publish only to loopback; run the matching stop playbook when finished. Redis has no authentication and PostgreSQL uses public sample credentials, so never expose these services to an untrusted network or use real data. The package-install playbook changes the local machine and requires elevated privileges. `--check` is a preview and not every module supports it fully. Before targeting remote systems, inspect inventory, use `--limit`, verify authorization, and review `--diff`. Do not put credentials in command-line extra variables or commit plaintext secrets. Encryption does not make a committed vault password safe; rotate any exposed real secret.

If Ansible cannot find the inventory, run commands from this folder or pass `-i inventory.ini`. If service/package facts are empty, check whether the target supports the corresponding fact module and has the expected system utilities.
