# Docker service examples

Each child folder is a separate local Compose project. Start with one service at a time; each README documents its ports, files, inputs, expected behavior, and cleanup.

| Folder | Service | Local endpoint | Learning focus | Data behavior |
|---|---|---|---|---|
| [`django/`](./django/README.md) | Django development web app | `http://127.0.0.1:8001/` | Python dependency installation, app settings, health endpoint, image build | No persistent volume. |
| [`nginx/`](./nginx/README.md) | Nginx static web server | `http://127.0.0.1:8082/` | Web-server config, static content, custom image build | Serves sample HTML copied into the image; no persistent volume. |
| [`redis/`](./redis/README.md) | Redis cache | `127.0.0.1:6379` | Cache service, health check, disposable key/value data | Persistence disabled; data is disposable. |
| [`postgres/`](./postgres/README.md) | PostgreSQL database | `127.0.0.1:5433` | Database container, local-only credentials, readiness checks | Database directory uses temporary storage; data is not retained. |
| [`mysql/`](./mysql/README.md) | MySQL relational database | `127.0.0.1:3307` | SQL fundamentals, database initialization, readiness checks | Database directory uses temporary storage; data is not retained. |
| [`mongodb/`](./mongodb/README.md) | MongoDB document database | `127.0.0.1:27018` | Document queries, collections, readiness checks | Database directory uses temporary storage; data is not retained. |
| [`rabbitmq/`](./rabbitmq/README.md) | RabbitMQ broker and management UI | AMQP `127.0.0.1:5673`; UI `http://127.0.0.1:15673/` | Queues, message publishing, broker management | No persistent volume; messages are disposable. |
| [`prometheus/`](./prometheus/README.md) | Prometheus metrics server | `http://127.0.0.1:9090/` | Scrape configuration, targets, PromQL | TSDB uses temporary storage; metrics are not retained. |

## Safety and usage

- Docker Engine and the Docker Compose plugin are required.
- Compose files publish ports on `127.0.0.1` only. Do not remove the loopback binding for an unreviewed deployment.
- These configurations are for local learning, not production. The Django development server, Redis without authentication, and sample database credentials must never be exposed to untrusted networks.
- Run `docker compose config` before starting. Start only the service you intend to practice and run `docker compose down` afterward.
- Database, broker, and metrics data in these examples is intentionally ephemeral. Do not use the samples for data that must be retained.
