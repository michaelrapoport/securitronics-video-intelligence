.PHONY: install test lint format clean build run docker-build docker-run

# Development Setup
install:
	poetry install
	cd src/frontend && npm install

# Testing
test:
	poetry run pytest tests/
	cd src/frontend && npm test

# Linting and Formatting
lint:
	poetry run black src/ tests/
	poetry run isort src/ tests/
	poetry run mypy src/
	cd src/frontend && npm run lint

format:
	poetry run black src/ tests/
	poetry run isort src/ tests/
	cd src/frontend && npm run format

# Cleaning
clean:
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete
	find . -type f -name "*.pyo" -delete
	find . -type f -name "*.pyd" -delete
	find . -type d -name "*.egg-info" -exec rm -rf {} +
	find . -type d -name "*.egg" -exec rm -rf {} +
	find . -type d -name ".pytest_cache" -exec rm -rf {} +
	find . -type d -name ".coverage" -delete
	find . -type d -name "htmlcov" -exec rm -rf {} +
	find . -type d -name ".mypy_cache" -exec rm -rf {} +
	cd src/frontend && rm -rf node_modules/ dist/

# Building
build:
	poetry build
	cd src/frontend && npm run build

# Running locally
run:
	poetry run uvicorn src.python_backend.main:app --reload

# Docker commands
docker-build:
	docker-compose build

docker-run:
	docker-compose up

docker-stop:
	docker-compose down

# Database
db-init:
	poetry run python src/python_backend/db/init_db.py

# Pre-commit hooks
setup-hooks:
	poetry run pre-commit install

# Help
help:
	@echo "Available commands:"
	@echo "  make install      - Install all dependencies"
	@echo "  make test        - Run all tests"
	@echo "  make lint        - Run linting"
	@echo "  make format      - Format code"
	@echo "  make clean       - Clean build artifacts"
	@echo "  make build       - Build the project"
	@echo "  make run         - Run locally"
	@echo "  make docker-build- Build Docker containers"
	@echo "  make docker-run  - Run with Docker Compose"
	@echo "  make docker-stop - Stop Docker containers"
	@echo "  make db-init     - Initialize database"
	@echo "  make setup-hooks - Set up pre-commit hooks"
