# Docker Compose examples

This catalog has 50 independent Compose configurations including `../compose.yaml`. Run commands from `docker/examples`; published ports bind to `127.0.0.1`.

```bash
docker compose -f compose/02-loopback-port.yaml config
docker compose -f compose/02-loopback-port.yaml up -d
docker compose -f compose/02-loopback-port.yaml down
```

Some examples create named volumes or multiple services. `down` removes containers and networks but retains named volumes unless `-v` is supplied; inspect before deleting persistent data. Files use public images and contain no credentials.

| File | Concept |
|---|---|
| `compose/02-loopback-port.yaml` | Loopback-only port publishing |
| `compose/03-environment-map.yaml` | Environment mapping |
| `compose/04-environment-defaults.yaml` | Environment interpolation with safe defaults |
| `compose/05-http-healthcheck.yaml` | HTTP health check |
| `compose/06-restart-policy.yaml` | Restart policy |
| `compose/07-service-labels.yaml` | Service labels |
| `compose/08-custom-bridge.yaml` | Named bridge network |
| `compose/09-named-volume.yaml` | Named volume |
| `compose/10-tmpfs-mount.yaml` | Temporary in-memory filesystem |
| `compose/11-read-only-fs.yaml` | Read-only root filesystem |
| `compose/12-resource-limits.yaml` | CPU and memory limits |
| `compose/13-log-rotation.yaml` | Bounded json-file logs |
| `compose/14-init-process.yaml` | Init process |
| `compose/15-healthy-dependency.yaml` | Dependency health condition |
| `compose/16-profile-service.yaml` | Optional profile service |
| `compose/17-web-and-cache.yaml` | Two local services |
| `compose/18-network-alias.yaml` | Network-scoped alias |
| `compose/19-expose-only.yaml` | Expose only to Compose peers |
| `compose/20-internal-network.yaml` | Isolated internal network |
| `compose/21-network-ipam.yaml` | Custom bridge subnet |
| `compose/22-command-override.yaml` | Override the service command |
| `compose/23-entrypoint-override.yaml` | Override entrypoint and command |
| `compose/24-disable-healthcheck.yaml` | Disable image health check |
| `compose/25-graceful-stop.yaml` | Graceful stop window |
| `compose/26-shared-memory.yaml` | Shared memory size |
| `compose/27-file-descriptor-limit.yaml` | File descriptor limit |
| `compose/28-pull-policy.yaml` | Image pull policy |
| `compose/29-non-root-user.yaml` | Run a process as non-root |
| `compose/30-drop-capabilities.yaml` | Drop Linux capabilities |
| `compose/31-no-new-privileges.yaml` | Prevent privilege escalation |
| `compose/32-deploy-resource-limits.yaml` | Deploy resource limits |
| `compose/33-working-directory.yaml` | Set container working directory |
| `compose/34-custom-hostname.yaml` | Set container hostname |
| `compose/35-dns-search.yaml` | Configure DNS search suffix |
| `compose/36-multiple-networks.yaml` | Attach to two networks |
| `compose/37-read-only-volume.yaml` | Read-only anonymous volume |
| `compose/38-restricted-worker.yaml` | Combine basic container restrictions |
| `compose/39-healthcheck-timing.yaml` | Health-check timing and retries |
| `compose/40-disable-logging.yaml` | Disable container log collection |
| `compose/41-memory-reservation.yaml` | Memory reservation and limit |
| `compose/42-cpu-shares.yaml` | Relative CPU shares |
| `compose/43-restart-on-failure.yaml` | Bound restart attempts |
| `compose/44-interactive-shell.yaml` | Allocate stdin and terminal |
| `compose/45-service-start-order.yaml` | Declare service start order |
| `compose/46-read-only-bind.yaml` | Read-only static file bind mount |
| `compose/47-compose-config.yaml` | Non-sensitive Compose config object |
| `compose/48-redis-cache.yaml` | Disposable Redis cache |
| `compose/49-redis-volume.yaml` | Redis with a named data volume |
| `compose/50-combined-security.yaml` | Resource limits and restricted filesystem |
