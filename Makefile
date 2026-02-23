VENV := .venv
PYTHON := $(VENV)/bin/python
PIP := $(VENV)/bin/pip

.PHONY: all setup run lint format clean rebuild

all: setup

setup:
	python3 -m venv $(VENV)
	$(PIP) install --upgrade pip
	$(PIP) install -r requirements.txt

run:
	$(PYTHON) src/main.py

lint:
	$(VENV)/bin/ruff check .

format:
	$(VENV)/bin/ruff format .

clean:
	rm -rf $(VENV) __pycache__ .pytest_cache .ruff_cache
	find . -type f -name "*.pyc" -delete

rebuild:
	./rebuild.sh
