#!/usr/bin/env bash
# 10X Vibe Marketer - Database Query Helper (Unix)
# Developed by 10x.in
# Usage: bash db/helpers/db-query.sh "SELECT * FROM campaigns LIMIT 5"

set -euo pipefail

QUERY="${1:?Usage: db-query.sh \"SQL QUERY\"}"
FORMAT="${2:-csv}"

DB_HOST="${DB_HOST:-localhost}"
DB_PORT="${DB_PORT:-5432}"
DB_USER="${DB_USER:-postgres}"
DB_PASSWORD="${DB_PASSWORD:-tenx_marketer_2024}"
DB_NAME="${DB_NAME:-postgres}"

export PGPASSWORD="$DB_PASSWORD"

# Try Docker exec first, then psql
if docker ps --filter "name=10x-marketer-db" --format "{{.Names}}" 2>/dev/null | grep -q "10x-marketer-db"; then
    docker exec 10x-marketer-db psql -U "$DB_USER" -d "$DB_NAME" -c "$QUERY" --"$FORMAT"
elif command -v psql &>/dev/null; then
    psql -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" -d "$DB_NAME" -c "$QUERY" --"$FORMAT"
else
    echo "ERROR: No database connection available. Run /setup to configure DoltgreSQL." >&2
    exit 1
fi
