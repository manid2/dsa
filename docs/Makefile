# ============================================================================
# Default targets
# ============================================================================
all: check

# `tests` is a no-op for docs: there are no executable tests; `build`
# produces the documentation.
tests:

# ============================================================================
# Variables & source file targets
# ============================================================================
include ../mk/venv.mk

SPHINXBUILD   = sphinx-build
SPHINXOPTS    =
SOURCEDIR     = .
BUILDDIR      = output

# `build` builds the HTML documentation.
build: html

html: venv
	$(Q)$(VENV_ACTIVATE) $(SPHINXBUILD) -M $@ \
		"$(SOURCEDIR)" "$(BUILDDIR)" $(SPHINXOPTS)

# ============================================================================
# Top level targets
# ============================================================================
# check: lint, then tests, then build the docs
check: lint tests build

clean:
	rm -rf "$(BUILDDIR)"

format:

lint:

.PHONY: all tests check clean format lint build html
