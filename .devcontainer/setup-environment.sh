#!/usr/bin/env bash
set -euo pipefail

export PATH="$HOME/.local/bin:$PATH"

if ! command -v uv >/dev/null 2>&1; then
    echo "Installing uv..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    export PATH="$HOME/.local/bin:$PATH"
fi

echo "Syncing Python environment with uv..."
uv sync

echo "Checking the environment..."
uv run python --version
uv run pip check

echo "Registering the Jupyter kernel..."
uv run python -m ipykernel install \
    --user \
    --name="sdi4313-hw1-uv" \
    --display-name="Python (uv - sdi4313-hw1)"