#!/usr/bin/env bash
set -euo pipefail

IMAGE_NAME=${IMAGE_NAME:-js-config-service}
IMAGE_TAG=${IMAGE_TAG:-latest}
CONTAINER_NAME=${CONTAINER_NAME:-js-config-service}
PORT=${PORT:-8080}

echo "==> Lint"
npm run lint

echo "==> Test"
npm run test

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

echo "Done: ${CONTAINER_NAME} is running at http://localhost:${PORT}"
