#!/usr/bin/env bash
#
# setup.sh — one-command bootstrap for the snapmaker U1 toolkit.
#
# Creates a Python virtual environment, installs the test/runtime
# dependencies, and runs the test suite. Safe to re-run; it reuses an
# existing .venv if one is already present.
#
# Usage:
#   ./setup.sh            # create venv, install deps, run tests
#   ./setup.sh --no-test  # create venv and install deps only
#
set -euo pipefail

# Always operate from the directory this script lives in.
cd "$(dirname "$0")"

VENV_DIR=".venv"
PYTHON="${PYTHON:-python3}"

echo "==> Creating virtual environment in ${VENV_DIR}"
"$PYTHON" -m venv "$VENV_DIR"

# shellcheck source=/dev/null
source "$VENV_DIR/bin/activate"

echo "==> Upgrading pip"
pip install --quiet --upgrade pip

echo "==> Installing dependencies (pytest Pillow numpy)"
pip install --quiet pytest Pillow numpy

if [ "${1:-}" = "--no-test" ]; then
  echo "==> Skipping tests (--no-test). Setup complete."
  echo "    Activate the environment with: source ${VENV_DIR}/bin/activate"
  exit 0
fi

echo "==> Running test suite"
python -m pytest -q

echo ""
echo "==> Setup complete. Activate the environment with:"
echo "    source ${VENV_DIR}/bin/activate"
