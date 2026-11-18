# Prometheus local service

A local Prometheus server for exploring scrape targets, time-series metrics, and PromQL. The included configuration scrapes Prometheus itself every 15 seconds.

## Files

| File | Purpose |
|---|---|
| `compose.yaml` | Runs Prometheus on loopback port `9090` with a read-only config mount and temporary TSDB storage. |
| `prometheus.yml` | Defines the scrape interval and the local Prometheus target. |

## Run and inspect

```bash
docker compose config
docker compose up -d
docker compose ps
```

Open `http://127.0.0.1:9090/targets` to see target health. In the expression browser, try `up` or `prometheus_tsdb_head_samples_appended_total`. Run `docker compose logs prometheus` for startup details and `docker compose down` to stop the service.

The time-series database is mounted as temporary storage; removing the project discards metrics. The web UI is unauthenticated, so keep it bound to loopback and do not expose it to untrusted networks. Add only targets that are authorized and reachable from the container.
