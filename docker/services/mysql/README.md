# MySQL local service

A disposable MySQL database for practicing SQL, connection strings, and container health checks. The host port is `3307` to avoid the common local MySQL port `3306`.

## Files

| File | Purpose |
|---|---|
| `compose.yaml` | Runs MySQL with sample-only credentials, a health check, and temporary database storage. |
| `.env.example` | Shows the local database settings; these values are public learning placeholders. |
| `.gitignore` | Excludes a local `.env` file. |

## Run and inspect

```powershell
Copy-Item .env.example .env
docker compose config
docker compose up -d
docker compose ps
docker compose exec db mysql -ulearner -plocal-only-sample learning -e "SELECT DATABASE();"
docker compose down
```

In Bash, use `cp .env.example .env`. The same sample credentials are the Compose defaults, so creating `.env` is optional for the first run.

The database directory is mounted as temporary storage. Removing the project discards its data. Bindings are loopback-only; do not expose this service or use sample credentials for real data. Supply different local values through an untracked `.env` file if practicing credential configuration.
