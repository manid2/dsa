# ============================================================================
# Default targets
# ============================================================================
all: tests check

# ============================================================================
# Variables & source file targets
# ============================================================================
include ../mk/venv.mk

venv: $(VENV_DONE)

$(VENV_DONE):
	$(MAKE) -C .. venv

# ============================================================================
# Top level targets
# ============================================================================
tests: venv
	$(VENV_ACTIVATE) pytest

check: venv
	$(VENV_ACTIVATE) pre-commit run ruff-check --all-files
	$(VENV_ACTIVATE) pre-commit run mypy --all-files

clean:

format: venv
	$(VENV_ACTIVATE) pre-commit run ruff-format --all-files

lint: venv
	$(VENV_ACTIVATE) pre-commit run ruff-check --all-files
	$(VENV_ACTIVATE) pre-commit run mypy --all-files

.PHONY: tests check clean format lint venv
