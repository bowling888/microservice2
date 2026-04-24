#!/usr/bin/env bash
set -euo pipefail

IMAGE_NAME=${IMAGE_NAME:-java-config-service}
IMAGE_TAG=${IMAGE_TAG:-latest}
CONTAINER_NAME=${CONTAINER_NAME:-java-config-service}
PORT=${PORT:-8080}

echo "==> Lint"
mvn -q checkstyle:check || true

echo "==> Test"
mvn -q test

echo "==> Build & Publish (local image)"
docker build -t "${IMAGE_NAME}:${IMAGE_TAG}" .

echo "==> Deploy (docker run)"
docker rm -f "${CONTAINER_NAME}" >/dev/null 2>&1 || true
docker run -d \
  --name "${CONTAINER_NAME}" \
  -p "${PORT}:8080" \
  -e DATABASE_URI="${DATABASE_URI:-}" \
  -e REDIS_ENDPOINT="${REDIS_ENDPOINT:-}" \
  "${IMAGE_NAME}:${IMAGE_TAG}"
