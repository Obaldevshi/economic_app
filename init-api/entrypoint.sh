#!/bin/sh
set -e

export PYTHONUNBUFFERED=1

PORT=8080

echo "=== entrypoint start ==="

if [ -z "$DATABASE_URL" ]; then
  echo "ERROR: DATABASE_URL is empty"
  exit 1
fi

echo "DATABASE_URL is set"
echo "Testing DB connection (10s timeout)..."

python - <<'PY'
import sys

from sqlalchemy import create_engine
from app.config.settings import settings

url = settings.database_url
try:
    engine = create_engine(url, connect_args={"connect_timeout": 10})
    with engine.connect():
        pass
    engine.dispose()
    print("DB connection: OK")
except Exception as exc:
    print(f"DB connection: FAIL — {type(exc).__name__}")
    sys.exit(1)
PY

echo "Running migrations..."
alembic upgrade head
echo "Starting API on 0.0.0.0:${PORT}..."
# The immediate Caddy peer observed on this Timeweb app's isolated bridge.
# Override on another host or if the proxy is moved. Never trust arbitrary peers.
exec uvicorn app.main:app --host 0.0.0.0 --port "${PORT}" \
    --proxy-headers --forwarded-allow-ips "${FORWARDED_ALLOW_IPS-172.18.0.3}"
