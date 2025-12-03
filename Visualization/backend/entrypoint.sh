#!/usr/bin/env bash
set -e

echo "Applying Superset database migrations..."
superset db upgrade

echo "Creating or updating admin user (if needed)..."
superset fab create-admin \
  --username "${SUPERSET_ADMIN_USERNAME:-admin}" \
  --firstname "${SUPERSET_ADMIN_FIRSTNAME:-Admin}" \
  --lastname "${SUPERSET_ADMIN_LASTNAME:-User}" \
  --email "${SUPERSET_ADMIN_EMAIL:-admin@localhost}" \
  --password "${SUPERSET_ADMIN_PASSWORD:-admin}" || true

echo "Initializing Superset..."
superset init

echo "Starting Gunicorn..."
exec gunicorn -b 0.0.0.0:8088 visualization_backend.app:create_app()


