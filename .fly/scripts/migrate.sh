#!/usr/bin/env bash
# Runs on every container start (called by /entrypoint).
# Applies the schema files in app/database/ to the configured database.

cd /var/www/html || exit 1

if [ -z "${DB_CONNECTION}" ] && [ -z "${DATABASE_URL}" ]; then
    echo "[migrate] No DB_CONNECTION/DATABASE_URL set, skipping migrations."
    exit 0
fi

echo "[migrate] Running database migrations..."
if php leaf db:migrate; then
    echo "[migrate] Done."
else
    echo "[migrate] Migration FAILED, app starts anyway. Check the output above." >&2
    exit 1
fi
