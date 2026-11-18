# Dockerfile examples

This catalog has 50 Dockerfiles including `../Dockerfile`. Build from `docker/examples` so the shared context paths resolve:

```bash
docker build -f dockerfiles/02-alpine-minimal/Dockerfile -t devops-alpine-minimal:local .
```

The examples use public base images and contain no credentials. Some builds download a base image or package. Review a Dockerfile before building it. `COPY` examples use the harmless files in `context/`; modern Docker/BuildKit is required for `COPY --chmod`.

| File | Concept |
|---|---|
| `dockerfiles/02-alpine-minimal/Dockerfile` | Minimal Alpine image |
| `dockerfiles/03-build-arguments/Dockerfile` | Build arguments with safe defaults |
| `dockerfiles/04-image-labels/Dockerfile` | Image metadata labels |
| `dockerfiles/05-runtime-environment/Dockerfile` | Runtime environment variables |
| `dockerfiles/06-working-directory/Dockerfile` | Working directory and generated file |
| `dockerfiles/07-copy-context-file/Dockerfile` | Copy a local build-context file |
| `dockerfiles/08-non-root-user/Dockerfile` | Run as a dedicated non-root user |
| `dockerfiles/09-exposed-port/Dockerfile` | Document an HTTP port |
| `dockerfiles/10-healthcheck/Dockerfile` | Add a local HTTP health check |
| `dockerfiles/11-multistage-copy/Dockerfile` | Copy an artifact from a build stage |
| `dockerfiles/12-package-install/Dockerfile` | Install an Alpine package without caching index files |
| `dockerfiles/13-exec-form-command/Dockerfile` | Use an exec-form command |
| `dockerfiles/14-entrypoint-and-arguments/Dockerfile` | Pair an entrypoint with default arguments |
| `dockerfiles/15-volume-mountpoint/Dockerfile` | Declare a container data mount point |
| `dockerfiles/16-shell-instruction/Dockerfile` | Choose a shell for RUN instructions |
| `dockerfiles/17-stop-signal/Dockerfile` | Set an explicit stop signal |
| `dockerfiles/18-copy-mode/Dockerfile` | Set copied-file permissions |
| `dockerfiles/19-python-base/Dockerfile` | Run a small Python expression |
| `dockerfiles/20-node-base/Dockerfile` | Run a small Node.js expression |
| `dockerfiles/21-nginx-static/Dockerfile` | Serve a copied static page |
| `dockerfiles/22-alpine-minimal-variant-2/Dockerfile` | Minimal Alpine image (variant 2) |
| `dockerfiles/23-build-arguments-variant-2/Dockerfile` | Build arguments with safe defaults (variant 2) |
| `dockerfiles/24-image-labels-variant-2/Dockerfile` | Image metadata labels (variant 2) |
| `dockerfiles/25-runtime-environment-variant-2/Dockerfile` | Runtime environment variables (variant 2) |
| `dockerfiles/26-working-directory-variant-2/Dockerfile` | Working directory and generated file (variant 2) |
| `dockerfiles/27-copy-context-file-variant-2/Dockerfile` | Copy a local build-context file (variant 2) |
| `dockerfiles/28-non-root-user-variant-2/Dockerfile` | Run as a dedicated non-root user (variant 2) |
| `dockerfiles/29-exposed-port-variant-2/Dockerfile` | Document an HTTP port (variant 2) |
| `dockerfiles/30-healthcheck-variant-2/Dockerfile` | Add a local HTTP health check (variant 2) |
| `dockerfiles/31-multistage-copy-variant-2/Dockerfile` | Copy an artifact from a build stage (variant 2) |
| `dockerfiles/32-package-install-variant-2/Dockerfile` | Install an Alpine package without caching index files (variant 2) |
| `dockerfiles/33-exec-form-command-variant-2/Dockerfile` | Use an exec-form command (variant 2) |
| `dockerfiles/34-entrypoint-and-arguments-variant-2/Dockerfile` | Pair an entrypoint with default arguments (variant 2) |
| `dockerfiles/35-volume-mountpoint-variant-2/Dockerfile` | Declare a container data mount point (variant 2) |
| `dockerfiles/36-shell-instruction-variant-2/Dockerfile` | Choose a shell for RUN instructions (variant 2) |
| `dockerfiles/37-stop-signal-variant-2/Dockerfile` | Set an explicit stop signal (variant 2) |
| `dockerfiles/38-copy-mode-variant-2/Dockerfile` | Set copied-file permissions (variant 2) |
| `dockerfiles/39-python-base-variant-2/Dockerfile` | Run a small Python expression (variant 2) |
| `dockerfiles/40-node-base-variant-2/Dockerfile` | Run a small Node.js expression (variant 2) |
| `dockerfiles/41-nginx-static-variant-2/Dockerfile` | Serve a copied static page (variant 2) |
| `dockerfiles/42-alpine-minimal-variant-3/Dockerfile` | Minimal Alpine image (variant 3) |
| `dockerfiles/43-build-arguments-variant-3/Dockerfile` | Build arguments with safe defaults (variant 3) |
| `dockerfiles/44-image-labels-variant-3/Dockerfile` | Image metadata labels (variant 3) |
| `dockerfiles/45-runtime-environment-variant-3/Dockerfile` | Runtime environment variables (variant 3) |
| `dockerfiles/46-working-directory-variant-3/Dockerfile` | Working directory and generated file (variant 3) |
| `dockerfiles/47-copy-context-file-variant-3/Dockerfile` | Copy a local build-context file (variant 3) |
| `dockerfiles/48-non-root-user-variant-3/Dockerfile` | Run as a dedicated non-root user (variant 3) |
| `dockerfiles/49-exposed-port-variant-3/Dockerfile` | Document an HTTP port (variant 3) |
| `dockerfiles/50-healthcheck-variant-3/Dockerfile` | Add a local HTTP health check (variant 3) |
