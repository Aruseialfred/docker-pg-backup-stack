# Docker PostgreSQL Backup Stack

Containerized PostgreSQL 16 setup using Docker Compose with automated pg_dump backup and restore scripts.

## Quick Start

    cp .env.example .env
    docker compose up -d
    ./scripts/backup.sh
    ./scripts/restore.sh backups/<backup_file>.sql
