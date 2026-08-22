FROM python:3.12-slim AS builder

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

WORKDIR /app

COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev --no-install-project

FROM python:3.12-slim AS runtime

WORKDIR /app

COPY --from=builder /app/.venv /app/.venv
ENV PATH="/app/.venv/bin:$PATH"

# src altındaki tüm dosyaları doğrudan /app/src içine kopyala
COPY src/ /app/src/

WORKDIR /app/src

EXPOSE 8000

# main.py doğrudan src içinde olduğu için 'main:app' olarak çağrılır
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
