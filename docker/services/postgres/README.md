# PostgreSQL local service

A disposable PostgreSQL instance for learning client connections and readiness checks. It is published on loopback port `5433`, avoiding the common local PostgreSQL port `5432`.

## Files

| File | Purpose |
|---|---|
| `compose.yaml` | Runs PostgreSQL with an obvious local-only password, a health check, and temporary database storage. |
| `.env.example` | Documents the sample database name/user/password values. These are public test values, not credentials. |
| `.gitignore` | Excludes the local `.env` file. |
| `README.md` | Run, inspect, cleanup, and practice instructions. |

## Run and inspect

```bash
Copy-Item .env.example .env
docker compose config
docker compose up -d
docker compose ps
docker compose exec db pg_isready -U learning -d learning
docker compose exec db psql -U learning -d learning -c "SELECT current_database();"
docker compose down
```

In PowerShell, `Copy-Item` is the copy command. In Bash, use `cp .env.example .env`.

`docker compose down` removes the container and the data is intentionally not persisted; the database directory is mounted as temporary storage. Do not use this sample for data you need to keep. Never expose the sample database to an untrusted network or reuse the placeholder password. For real deployments, use managed secret delivery, restricted network access, TLS, backups, updates, and an approved database service.
