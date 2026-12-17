#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$SCRIPT_DIR"
cd "$ROOT_DIR"

docker compose \
    --project-name todo-dev \
    --file docker-compose-dev.yml \
    --env-file .env.dev \
    up -d --build

echo "Development environment started!"