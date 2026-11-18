# Docker

This folder keeps Docker learning material separate from the other DevOps topics.

- [`index.html`](./index.html) — Docker learning path and lesson links.
- [`examples/`](./examples/) — a small Python HTTP service plus 50 Dockerfile examples and 50 Compose examples, with build/run guidance.
- [`services/`](./services/README.md) — separate local Compose projects for Django, Nginx, Redis, PostgreSQL, MySQL, MongoDB, RabbitMQ, and Prometheus, each with its own README and safety notes.

## Start learning

Open the browser lessons, then run the local example from the example directory:

```bash
cd examples
docker compose up --build
```

Check `http://127.0.0.1:8080/health`, inspect the container with `docker compose ps`, and stop it with:

```bash
docker compose down
```

The example binds to loopback for local practice. Do not put credentials in the image, Dockerfile, build arguments, or Compose configuration.
