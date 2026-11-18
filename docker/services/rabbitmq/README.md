# RabbitMQ local service

A disposable RabbitMQ broker for learning queues, message delivery, and the management interface. AMQP is published on host port `5673`; the browser UI is on `15673`.

## Files

| File | Purpose |
|---|---|
| `compose.yaml` | Runs RabbitMQ with its management plugin, sample-only credentials, a health check, and loopback-only ports. |
| `.env.example` | Documents the local UI/broker login placeholders. |
| `.gitignore` | Excludes a local `.env` file. |

## Run and inspect

```powershell
Copy-Item .env.example .env
docker compose config
docker compose up -d
docker compose ps
```

Open `http://127.0.0.1:15673/` and sign in using the values in `.env` (or the Compose defaults). Use `docker compose logs broker` to inspect startup and `docker compose down` to stop and remove the broker.

This example has no persistent volume, so queues and messages are disposable. The sample login is public and must never be reused; the management UI and AMQP port are bound to loopback only. Do not expose this broker to untrusted networks.
