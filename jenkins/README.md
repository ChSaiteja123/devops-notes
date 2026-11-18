# Jenkins CI/CD

This module introduces Jenkins installation, initial setup, pipeline configuration,
and safe local practice. Start with the [visual guide](./index.html), then follow the
[installation guide](./installation.html) and [configuration guide](./configuration.html).

## Files

- `index.html` — visual overview and learning path.
- `installation.html` — local Docker Compose setup and teardown.
- `configuration.html` — controller, credentials, agents, and pipeline guidance.
- `examples/compose.yaml` — local-only Jenkins controller container.
- `examples/Jenkinsfile` — starter declarative pipeline for a Python project.

## Quick start

Requirements: Docker Engine with the Compose plugin.

```powershell
cd jenkins\examples
docker compose up -d
docker compose logs jenkins
```

Open `http://localhost:8080` and follow Jenkins' first-run setup wizard. Keep the
initial administrator secret local; do not commit it or share the container logs.
To stop Jenkins without removing its data, run `docker compose down`. To also erase
the local Jenkins home, use `docker compose down --volumes` only when you intend to
delete that data.

The example is for local learning, not a production deployment. It does not publish
the inbound agent port or mount the host Docker socket. For production, use the
official Jenkins security, backup, networking, and controller/agent guidance.

The sample `Jenkinsfile` targets an agent labeled `python`. Configure a separate
Linux build agent with Python 3 and Git, then assign it that label; the Compose
container is the controller and is not configured as a build agent.
