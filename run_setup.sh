#!/bin/bash

set -euo pipefail

if ! command -v python3 >/dev/null 2>&1; then
  echo "python3 is required but not installed. Please install Python 3 before running this script."
  exit 1
fi

VENV_PATH="./venv"

if [ ! -d "$VENV_PATH" ]; then
  echo "Creating Python virtual environment in $VENV_PATH"
  python3 -m venv "$VENV_PATH"
else
  echo "Virtual environment already exists at $VENV_PATH"
fi

# shellcheck disable=SC1091
source "$VENV_PATH/bin/activate"

echo "Upgrading pip"
python -m pip install --upgrade pip

echo "Installing required packages"
pip install deepface scikit-learn numpy pillow opencv-python-headless

echo "\nSetup complete!"
echo "To activate the virtual environment in the future, run:"
echo "  source $VENV_PATH/bin/activate"
