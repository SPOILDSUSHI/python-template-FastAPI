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

```bash
uv run uvicorn app.main:app --reload --port 8080
```

Starter endpoints:
- `GET /` — greeting payload
- `GET /health` — health check
- `GET /docs` — interactive OpenAPI documentation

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
