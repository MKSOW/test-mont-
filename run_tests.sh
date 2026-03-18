#!/usr/bin/env bash
set -euo pipefail

# Script de l'exercice 3 — enchaîne plusieurs runs Locust headless et écrit des CSV
# Définit la variable HOST si non fournie : export HOST=http://TON_IP:3000
HOST=${HOST:-http://localhost:3000}

for users in 10 50 100; do
  csv_prefix="rapport_${users}users"
  echo "🚀 Lancement du test avec ${users} utilisateurs contre ${HOST}..."
  locust -f parcours.py \
    --headless \
    --users ${users} \
    --spawn-rate 10 \
    --run-time 30s \
    --host="${HOST}" \
    --csv="${csv_prefix}"
  echo "✅ Rapport généré : ${csv_prefix}_stats.csv"
done

echo "🎉 Tous les tests sont terminés !"
