#!/usr/bin/env bash
# free signals: https://194-242-56-10.sslip.io/m/gh
set -euo pipefail
cd /opt/jarvis/futures-engine
docker compose exec -T engine python -c "import os; from app.housekeeping import run_housekeeping; print(run_housekeeping(os.environ['DATABASE_URL']))"
