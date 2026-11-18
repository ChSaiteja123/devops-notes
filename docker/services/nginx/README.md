# Nginx local service

A small Nginx image serving a static sample page with a read-only configuration and document root. The host port is bound to loopback only.

## Files

| File | Purpose |
|---|---|
| `Dockerfile` | Builds an Nginx image with the sample configuration and static page. |
| `.dockerignore` | Keeps unrelated local files out of the image build context. |
| `compose.yaml` | Builds and runs the image with a read-only root and loopback-only port. |
| `nginx.conf` | Defines a small HTTP server and a `/health` endpoint. |
| `html/index.html` | Static sample page copied into the image. |
| `README.md` | Usage and practice notes. |

## Run and inspect

```bash
docker compose config
docker compose up -d
curl http://127.0.0.1:8082/
curl http://127.0.0.1:8082/health
docker compose logs
docker compose down
```

The example builds from the official Nginx image, has no persistent writable data volume, and exposes no port beyond localhost. Replace only the example content for learning; do not mount host secrets or treat this minimal server block as a production TLS/proxy configuration.
