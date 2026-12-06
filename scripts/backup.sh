#!/usr/bin/env bash
set -euo pipefail
source .env

TIMESTAMP=$(date +%Y%m%d_%H%M%S)
OUTPUT="backups/${POSTGRES_DB}_${TIMESTAMP}.sql"

docker exec -t pg_lab_db pg_dump -U "$POSTGRES_USER" "$POSTGRES_DB" > "$OUTPUT"
echo "Backup saved to $OUTPUT"
