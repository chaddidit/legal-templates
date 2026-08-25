#!/usr/bin/env bash
# Idempotent dependency setup for the legal-templates tooling.
#
# Creates a project-local virtual environment and installs the pinned
# Python dependencies. Safe to run repeatedly: venv creation is a no-op
# when .venv already exists, and pip install converges to the pinned
# versions in requirements.txt.
set -euo pipefail

cd "$(dirname "$0")/.."

# The venv module (ensurepip) is not present in every base image. Install
# it once if missing so `python3 -m venv` can bootstrap pip.
if ! python3 -c "import ensurepip" >/dev/null 2>&1; then
  echo "python3 venv support missing; installing python3-venv..."
  sudo apt-get update -qq
  sudo apt-get install -y -qq python3-venv
fi

python3 -m venv .venv
.venv/bin/pip install --upgrade pip
.venv/bin/pip install -r requirements.txt

echo "legal-templates environment ready: $(.venv/bin/python --version)"
