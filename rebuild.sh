#!/bin/bash
set -e
echo "♻️  Rebuilding project environment..."
rm -rf .venv __pycache__ .pytest_cache .ruff_cache
find . -type f -name "*.pyc" -delete
./setup.sh
echo "✅ Rebuild complete!"
