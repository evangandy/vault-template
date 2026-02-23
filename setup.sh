#!/bin/bash
set -e

echo "🚀 Setting up project..."

python3 -m venv .venv
.venv/bin/pip install --upgrade pip
.venv/bin/pip install -r requirements.txt

echo "✅ Done! Run 'source .venv/bin/activate' to activate your environment."
