# ============================================================================
# Default targets
# ============================================================================
all: tests check

# ============================================================================
# Variables & source file targets
# ============================================================================
include ../mk/venv.mk

# ============================================================================
# Top level targets
# ============================================================================
tests: venv
	$(VENV_ACTIVATE) pytest

lint: venv
	$(VENV_ACTIVATE) pre-commit run ruff-check --all-files
	$(VENV_ACTIVATE) pre-commit run mypy --all-files

# check: lint, then tests (build is a no-op for python)
check: lint tests

clean:

format: venv
	$(VENV_ACTIVATE) pre-commit run ruff-format --all-files

.PHONY: tests check clean format lint venv
