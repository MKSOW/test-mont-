#!/usr/bin/env bash
set -euo pipefail

# Create a virtualenv in .venv, activate it and install locust
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
pip install locust

echo "Virtualenv created at .venv and locust installed. Activate it with: source .venv/bin/activate"
