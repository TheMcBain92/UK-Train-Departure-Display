#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

if [[ -x ".venv/bin/python" ]]; then
    PYTHON=".venv/bin/python"
else
    PYTHON="python3"
fi

exec "$PYTHON" ./src/main.py --display ssd1322 --width 256 --height 64 --interface spi --mode 1 --rotate 2
