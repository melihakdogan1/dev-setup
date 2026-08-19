FROM python:3.12-slim

# uv kurulumunu resmi imajdan kopyala
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

WORKDIR /app

# Bağımlılık dosyalarını kopyala
COPY pyproject.toml uv.lock ./

# Bağımlılıkları senkronize et (sanal ortam üretmeden sistem Python'ına yükler)
RUN uv sync --frozen --no-dev

# Kaynak kodları kopyala
COPY src/ ./src/

CMD ["uv", "run", "python", "-m", "src.main"]
