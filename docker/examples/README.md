# Docker local examples

This folder contains a tiny Python HTTP service and a Dockerfile/Compose setup for local practice. The service has no external dependencies and returns fixed learning responses.

Run Docker commands from this directory. Docker Engine and the Docker Compose plugin must be installed and running.

## Files and concepts

| File | What | Why | Use | Input / prerequisites | Output |
|---|---|---|---|---|---|
| `app.py` | Small standard-library HTTP server with `/`, `/health`, and `/version` endpoints. | Provides a real process for building, health-checking, and running in a container without installing app packages. | Run locally with `python app.py` or through Docker Compose. | Python 3.12+ for a direct run; port 8080 must be available. | HTTP responses on port 8080; `/health` responds with `ok`. |
| `Dockerfile` | Builds a Python 3.12 slim image, copies the app, runs as a non-root user, and declares a health check. | Demonstrates a small image, explicit user, working directory, command, and health check. | `docker build -t devops-demo:local .` | Docker Engine; `app.py` in build context; access to the base image. | Local image `devops-demo:local`. |
| `.dockerignore` | Excludes local state, credentials, caches, Git data, and generated files from the build context. | Avoids copying unnecessary or sensitive local files into the build context. | Docker reads this file during `docker build`. | Keep at the build-context root; review patterns when adding files. | A smaller, safer build context; ignored files are not sent to the builder. |
| `compose.yaml` | Defines the local app build, localhost-only port mapping, environment, read-only root filesystem, and resource limits. | Makes repeatable local runs easy while demonstrating container restrictions. | `docker compose up --build`; stop with `docker compose down`. | Docker Engine and Compose; host port 8080 free. | Container reachable at `http://127.0.0.1:8080`; health status reported by Docker. |

## Example catalogs

The [`dockerfiles/`](./dockerfiles/README.md) folder contains 49 additional standalone Dockerfiles, bringing this folder to **50 Dockerfile examples** including the root `Dockerfile`. Build one from this directory so the repository root remains its build context:

```bash
docker build -f dockerfiles/02-alpine-minimal/Dockerfile -t devops-alpine-minimal:local .
```

The [`compose/`](./compose/README.md) folder contains 49 additional Compose configurations, bringing this folder to **50 Compose examples** including the root `compose.yaml`. Validate or start an individual example from this directory:

```bash
docker compose -f compose/02-loopback-port.yaml config
docker compose -f compose/02-loopback-port.yaml up -d
docker compose -f compose/02-loopback-port.yaml down
```

The catalog configurations use loopback-only published ports where applicable. Review each example before starting it; some intentionally create named volumes or additional containers. Remove those resources with the matching Compose project cleanup when finished. Do not put credentials in example files.

## Try it

```bash
docker compose up --build
```

In another terminal:

```bash
curl http://127.0.0.1:8080/
curl http://127.0.0.1:8080/health
curl http://127.0.0.1:8080/version
docker compose ps
docker compose logs
```

Stop and remove the container:

```bash
docker compose down
```

The Compose port is bound to loopback, not all network interfaces. Do not add credentials to the Dockerfile, build arguments, image, Compose file, or source tree. The example is for local learning, not a production server.
