#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$SCRIPT_DIR"
cd "$ROOT_DIR"

COMPOSE=(
    docker compose
    --project-name todo-prod
    --file docker-compose.yml
    --env-file .env
)

"${COMPOSE[@]}" pull crud_webapi migration

"${COMPOSE[@]}" up -d

echo "Production deployment completed!"
