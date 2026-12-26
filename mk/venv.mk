GIT_ROOT:=$(shell git rev-parse --show-toplevel)

include $(GIT_ROOT)/mk/common.mk

# uv-based virtual environment for python and docs
VENV_DIR:=$(GIT_ROOT)/.venv
VENV_BIN_DIR:=$(VENV_DIR)/bin
VENV_ACTIVATE:=. $(VENV_BIN_DIR)/activate;
VENV_DONE:=$(VENV_DIR)/done

# Python version managed by uv
venv: $(VENV_DONE)

$(VENV_DONE): $(GIT_ROOT)/pyproject.toml
	@command -v uv >/dev/null 2>&1 || { echo "ERROR: uv not installed. See https://docs.astral.sh/uv/getting-started/installation/"; exit 1; }
	test -d $(VENV_DIR) || cd $(GIT_ROOT) && uv venv --seed
	cd $(GIT_ROOT) && uv sync --all-groups
	touch $(VENV_DONE)
