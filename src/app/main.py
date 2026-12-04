from fastapi import FastAPI

app = FastAPI(title="Python Template API", version="0.1.0")


@app.get("/")
async def index() -> dict[str, str]:
    """Return a greeting message for the root endpoint.

    Returns:
        A JSON payload with a greeting message.
    """
    return {"message": "Hello World"}


@app.get("/health")
async def health() -> dict[str, str]:
    """Return the service health status.

    Returns:
        A JSON payload indicating the service is healthy.
    """
    return {"status": "ok"}
