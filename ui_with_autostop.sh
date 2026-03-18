#!/usr/bin/env bash
set -euo pipefail

# Lance Locust UI puis arrête automatiquement après un délai choisi par l'utilisateur.
# Usage:
#   HOST=https://tajwid.ai/todoapp ./ui_with_autostop.sh
# Optionally set LOCUST_EXEC to point to the locust binary to use.

HOST=${HOST:-https://tajwid.ai/todoapp}
LOCUST_EXEC=${LOCUST_EXEC:-/home/mamadou/TEST_MONTEE/.venv/bin/locust}
WEB_PORT=${WEB_PORT:-8089}

echo "Starting Locust web UI (host=${HOST}) using ${LOCUST_EXEC}..."

"${LOCUST_EXEC}" -f parcours.py --host "${HOST}" --web-port ${WEB_PORT} &
LOCUST_PID=$!

sleep 1

# Open browser (xdg-open works on most Linux distros)
if command -v xdg-open >/dev/null 2>&1; then
  xdg-open "http://localhost:${WEB_PORT}"
else
  echo "Open your browser at: http://localhost:${WEB_PORT}"
fi

echo "Locust UI started (pid ${LOCUST_PID})."
echo "Configure 'Total users' and 'Spawn rate' in the browser and click Start swarming."
echo
read -p "Once you've clicked Start in the UI, press ENTER here to begin the auto-stop timer..."

read -p "Enter number of seconds to wait before stopping Locust (default 60): " RUNTIME
RUNTIME=${RUNTIME:-60}

echo "Auto-stop timer started: will stop Locust in ${RUNTIME} seconds..."
sleep ${RUNTIME}

echo "Stopping Locust (pid ${LOCUST_PID})..."
kill ${LOCUST_PID} || true
wait ${LOCUST_PID} 2>/dev/null || true

echo "Locust stopped. If you need the CSV reports, rerun headless with --csv option or download from UI before stopping."
