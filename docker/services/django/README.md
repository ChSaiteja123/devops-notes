# Django local service

A minimal Django project for practicing Python app containerization. It uses Django's development server and is for local learning only.

## Files

| File | Purpose |
|---|---|
| `app.py` | Optional WSGI bootstrap for comparison; Compose starts the app with `manage.py runserver`. |
| `manage.py` | Runs Django management commands and starts the development server. |
| `requirements.txt` | Pins the Django dependency used in the example. |
| `Dockerfile` | Installs dependencies, copies the project, runs as a non-root user, and starts the development server. |
| `compose.yaml` | Builds the image and publishes only to `127.0.0.1:8001`. |
| `README.md` | Usage, learning tasks, and safety notes. |
| `project/__init__.py` | Marks the Django project as a Python package. |
| `project/settings.py` | Minimal local settings and environment-based secret key. |
| `project/urls.py` | Routes home and health paths. |
| `project/wsgi.py` | WSGI application entry point. |
| `project/views.py` | Returns fixed text responses without external systems. |

## Run

```bash
docker compose config
docker compose up --build
```

In another terminal:

```bash
curl http://127.0.0.1:8001/
curl http://127.0.0.1:8001/health
docker compose ps
docker compose logs
```

Stop it with `docker compose down`.

## Practice

1. Change the home response and rebuild.
2. Add a URL route and a view, then verify the response.
3. Inspect the running user with `docker compose exec web id`.
4. Observe the health status and explain what the endpoint check proves—and what it does not.

The Compose `SECRET_KEY` fallback is a public, disposable placeholder. Never reuse it, expose this service publicly, or use Django's development server for production. Use a secret manager, production WSGI/ASGI server, hardened settings, and a reviewed deployment design for real workloads.
