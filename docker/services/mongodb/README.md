# MongoDB local service

A disposable MongoDB instance for learning document databases, collections, and the `mongosh` shell. It uses host port `27018` to avoid a conflict with a common local MongoDB port.

## Files

| File | Purpose |
|---|---|
| `compose.yaml` | Runs MongoDB with a readiness check, loopback-only port, and temporary database storage. |

## Run and inspect

```bash
docker compose config
docker compose up -d
docker compose ps
docker compose exec db mongosh --quiet --eval "db.getSiblingDB('learning').examples.insertOne({topic: 'documents'})"
docker compose exec db mongosh --quiet --eval "db.getSiblingDB('learning').examples.find()"
docker compose down
```

The database directory is mounted as temporary storage, so removing the project discards all documents. This learning instance has no authentication; keep it on loopback and never expose it to untrusted networks or store sensitive data in it.
