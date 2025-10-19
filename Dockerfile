# Multi-stage build for optimized container size
FROM python:3.9-slim as python-base

# Python build stage
FROM python-base as python-build
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Install Poetry
RUN curl -sSL https://install.python-poetry.org | python3 -

# Copy Python project files
WORKDIR /app
COPY pyproject.toml poetry.lock* ./
COPY src/ ./src/

# Install Python dependencies
RUN poetry config virtualenvs.create false \
    && poetry install --no-interaction --no-ansi --no-root

# Node.js build stage
FROM node:18 as node-build
WORKDIR /app/frontend
COPY src/frontend/package*.json ./
COPY src/frontend/ ./

# Install and build frontend
RUN npm ci
RUN npm run build

# Final stage
FROM python-base
WORKDIR /app

# Copy built artifacts from previous stages
COPY --from=python-build /app ./
COPY --from=node-build /app/frontend/dist ./static

# Runtime dependencies
RUN apt-get update && apt-get install -y \
    libgl1-mesa-glx \
    && rm -rf /var/lib/apt/lists/*

# Set environment variables
ENV PYTHONPATH=/app/src
ENV PYTHONUNBUFFERED=1

# Expose ports
EXPOSE 8000

# Health check
HEALTHCHECK --interval=30s --timeout=30s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:8000/health || exit 1

# Start command
CMD ["poetry", "run", "uvicorn", "src.python_backend.main:app", "--host", "0.0.0.0", "--port", "8000"]
