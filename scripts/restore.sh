#!/usr/bin/env bash
set -euo pipefail
source .env

BACKUP_FILE="${1:?Usage: ./scripts/restore.sh path/to/backup.sql}"
docker exec -i pg_lab_db psql -U "$POSTGRES_USER" -d "$POSTGRES_DB" < "$BACKUP_FILE"
echo "Restored from $BACKUP_FILE"
