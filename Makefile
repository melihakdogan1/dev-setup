.PHONY: install run test lint format check clean docker-build docker-up docker-down

install:
	uv sync

run:
	uv run uvicorn prodromstaj.main:app --reload --port 8000

test:
	uv run pytest -v --cov=src

lint:
	uv run ruff check .
	uv run mypy src

format:
	uv run ruff format .

check: lint test

clean:
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete
	rm -rf .pytest_cache .coverage htmlcov .mypy_cache

docker-build:
	docker build -t prodromstaj-app .

docker-up:
	docker compose up -d

docker-down:
	docker compose down
