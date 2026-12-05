FROM registry.access.redhat.com/ubi9/python-312:latest AS builder

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

USER 0

ENV UV_COMPILE_BYTECODE=1 \
    UV_LINK_MODE=copy \
    UV_PYTHON=/usr/bin/python3.12 \
    UV_PYTHON_DOWNLOADS=0

WORKDIR /app

# Install third-party dependencies first for better layer caching
COPY pyproject.toml uv.lock ./
RUN uv sync --locked --no-install-project --no-dev

# Copy application source and install the project package into .venv
COPY README.md ./
COPY src ./src
RUN uv sync --locked --no-dev --no-editable


FROM registry.access.redhat.com/ubi9/python-312-minimal:latest AS runtime

USER 0

WORKDIR /app

COPY --from=builder --chown=1001:0 /app/.venv /app/.venv
RUN chgrp -R 0 /app && chmod -R g=u /app

ENV PATH="/app/.venv/bin:$PATH" \
    PYTHONUNBUFFERED=1 \
    WEB_CONCURRENCY=4

USER 1001

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD ["python", "-c", "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8080/health')"]

CMD ["gunicorn", "app.main:app", "--worker-class", "uvicorn_worker.UvicornWorker", "--bind", "0.0.0.0:8080", "--no-control-socket", "--access-logfile", "-", "--error-logfile", "-"]
