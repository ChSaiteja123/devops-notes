# Redis local service

A disposable Redis cache for local command practice. Authentication and persistence are intentionally disabled; the Compose port is bound to localhost only.

## Files

| File | Purpose |
|---|---|
| `compose.yaml` | Runs Redis with persistence disabled, a health check, and localhost-only port publishing. |
| `README.md` | Usage, learning tasks, and safety notes. |

## Run and inspect

```bash
docker compose config
docker compose up -d
docker compose ps
docker compose exec redis redis-cli PING
docker compose exec redis redis-cli SET learning-key "hello"
docker compose exec redis redis-cli GET learning-key
docker compose down
```

Expected checks: `PING` returns `PONG`; `GET learning-key` returns `hello`. `docker compose down` removes the container and the data is intentionally not persisted.

Never expose this unauthenticated service to a network or use it for real data. A production Redis deployment requires authentication/identity controls, network isolation, TLS as appropriate, persistence and recovery design, monitoring, and capacity planning.
