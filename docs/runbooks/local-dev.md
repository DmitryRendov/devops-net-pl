# Local Development

How to run and debug the blog (Django + Wagtail + PostgreSQL + Caddy) on your machine.

## Prerequisites
- Docker and Docker Compose
- Python 3.12+ (only needed if you run Django outside the container)
- A `.env` file in the repository root (copy from `.env.example`)

## Environment
The application reads configuration from `.env`. The required variables are the database connection (`DATABASE_URL` or discrete `POSTGRES_*` values), `DJANGO_SECRET_KEY`, `DJANGO_DEBUG`, and the email provider API key. For local work set `DJANGO_DEBUG=1` so Django serves static files and shows full tracebacks.

## Run the stack
Bring everything up with Docker Compose from the repository root:

```bash
docker compose up --build
```

This starts three services: `web` (Django/Wagtail), `postgres`, and `caddy` (reverse proxy and TLS). The site is available at `http://localhost`. The Wagtail admin is at `http://localhost/admin`.

On first run, apply migrations and create an admin user:

```bash
docker compose exec web python manage.py migrate
docker compose exec web python manage.py createsuperuser
```

Stop the stack with `docker compose down`. Add `-v` to also remove the database volume and start clean.

## Health check
The app exposes `GET /health`, which verifies application startup and database connectivity. It returns `200` when healthy and `503` otherwise, and is the same endpoint used as the container liveness probe in production. Verify it locally with:

```bash
curl -i http://localhost/health
```

## Debugging
For interactive debugging, run Django directly so you can attach a debugger and get live reload:

```bash
docker compose up postgres caddy -d
python manage.py runserver 0.0.0.0:8000
```

Set breakpoints in VS Code using the Python debugger attached to `manage.py runserver`, or insert `breakpoint()` in the code. Application logs are written to stdout; view container logs with `docker compose logs -f web`.

To inspect the database directly:

```bash
docker compose exec postgres psql -U $POSTGRES_USER -d $POSTGRES_DB
```

## Common tasks
Collect static assets after changing CSS/JS: `docker compose exec web python manage.py collectstatic --noinput`. Create migrations after model changes: `docker compose exec web python manage.py makemigrations`. Run the test suite: `docker compose exec web python manage.py test`.
