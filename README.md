# Python Template

Modern Python project template for FastAPI services and installable libraries, powered by `uv`, Ruff, Mypy, pytest, and `pip-audit`.

## Prerequisites

Install [`uv`](https://docs.astral.sh/uv/getting-started/installation/):

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

## Quick Start

1. **Create a repository from this template** and clone it locally.
2. **Customize project metadata** in `pyproject.toml` (project `name`, `description`, `authors`, and package path if renaming `src/app`).
3. **Sync Python and dependencies** (`uv` reads `.python-version` and installs Python 3.12 + all locked dependencies into `.venv`):

   ```bash
   uv sync
   ```

4. **Install pre-commit hooks:**

   ```bash
   uv run pre-commit install
   ```

## Running the FastAPI App

Development (auto-reload):

```bash
uv run uvicorn app.main:app --reload --port 8080
```

Production (Gunicorn with Uvicorn workers):

```bash
uv run gunicorn app.main:app --worker-class uvicorn_worker.UvicornWorker --bind 0.0.0.0:8080 --workers 4
```

Starter endpoints:
- `GET /` — greeting payload
- `GET /health` — health check
- `GET /docs` — interactive OpenAPI documentation

## Docker (Production)

Build and run directly with Docker:

```bash
docker build -t python-template:latest .
docker run -d --name python-template -p 8080:8080 python-template:latest
```

Or with Docker Compose:

```bash
docker compose up -d --build
```

Push to a container registry:

```bash
docker tag python-template:latest <registry>/<user>/python-template:latest
docker push <registry>/<user>/python-template:latest
```

Override worker count at runtime with `-e WEB_CONCURRENCY=2` (defaults to `4`).

## Common Development Commands

```bash
# Run tests with branch coverage
uv run pytest --cov --cov-report=term-missing

# Lint (and optionally auto-fix)
uv run ruff check .
uv run ruff check --fix .

# Format check / format
uv run ruff format --check .
uv run ruff format .

# Static type checking
uv run mypy src tests

# Dependency vulnerability audit
uv run pip-audit

# Build wheel and sdist (for library projects)
uv build
```

## Adding Dependencies

```bash
uv add <package>         # runtime dependency
uv add --dev <package>   # development dependency
```
