FROM python:3.14-slim

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

WORKDIR /app

ENV PATH="/app/.venv/bin:$PATH"

COPY "./config/pyproject.toml" "pyproject.toml"
COPY "./config/uv.lock" "uv.lock"
COPY "./config/.python-version" ".python-version"

RUN uv sync --locked

COPY app.py clothing-model.onnx ./

EXPOSE 8080

ENTRYPOINT ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8080"]