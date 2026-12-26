# ============================================================================
# Default targets
# ============================================================================
all: tests check

# ============================================================================
# Targets for sub directories
# ============================================================================
SUB_DIRS:=c cpp python3 docs

TESTS_SUB_DIRS:=$(foreach subdir,$(SUB_DIRS),tests-$(subdir))
CHECK_SUB_DIRS:=$(foreach subdir,$(SUB_DIRS),check-$(subdir))
CLEAN_SUB_DIRS:=$(foreach subdir,$(SUB_DIRS),clean-$(subdir))

# python3 and docs have venv-based format/lint; c/cpp handled by pre-commit hooks
FORMAT_SUB_DIRS:=$(foreach subdir,python3 docs,format-$(subdir))
LINT_SUB_DIRS:=$(foreach subdir,python3 docs,lint-$(subdir))

$(SUB_DIRS): venv
	$(MAKE) -C $@

$(TESTS_SUB_DIRS): venv
	$(MAKE) -C $(@:tests-%=%) tests

$(CHECK_SUB_DIRS): $(TESTS_SUB_DIRS)
	$(MAKE) -C $(@:check-%=%) check

$(CLEAN_SUB_DIRS):
	$(MAKE) -C $(@:clean-%=%) clean

$(FORMAT_SUB_DIRS):
	$(MAKE) -C $(@:format-%=%) format

$(LINT_SUB_DIRS):
	$(MAKE) -C $(@:lint-%=%) lint

# ============================================================================
# Setup uv venv for python and docs
# ============================================================================
include mk/venv.mk

venv: $(VENV_DONE)

$(VENV_DONE): pyproject.toml
	@command -v uv >/dev/null 2>&1 || { echo "ERROR: uv not installed. See https://docs.astral.sh/uv/getting-started/installation/"; exit 1; }
	uv venv --seed
	uv sync --all-groups
	touch $(VENV_DONE)

# ============================================================================
# Targets for C++ binaries
# ============================================================================
CPP_SRCS:=$(shell $(GIT_LS) -- 'cpp/**/*.cpp')
CPP_BINS:=$(CPP_SRCS:.cpp=)

CPP_BINS_CHECK:=$(addsuffix -check,$(CPP_BINS))
CPP_BINS_CLEAN:=$(addsuffix -clean,$(CPP_BINS))
CPP_SRCS_FORMAT:=$(addsuffix -format,$(CPP_BINS))
CPP_SRCS_LINT:=$(addsuffix -lint,$(CPP_BINS))

CPP_ALL:=$(CPP_BINS) $(CPP_BINS_CLEAN) $(CPP_SRCS_FORMAT) $(CPP_SRCS_LINT)

$(CPP_BINS_CHECK):
	$(Q)$(MAKE) -C cpp $(@:cpp/%=%)

$(CPP_ALL):
	$(MAKE) -C cpp $(@:cpp/%=%)

# ============================================================================
# Top level targets
# ============================================================================
tests: $(TESTS_SUB_DIRS)

check: $(CHECK_SUB_DIRS)

clean: $(CLEAN_SUB_DIRS)
	rm -rf $(VENV_DIR)

format: $(FORMAT_SUB_DIRS)

lint: $(LINT_SUB_DIRS)

tags:
	./mktags

.PHONY: venv tests check clean format lint tags $(SUB_DIRS) $(CLEAN_SUB_DIRS)\
	$(TESTS_SUB_DIRS) $(FORMAT_SUB_DIRS) $(LINT_SUB_DIRS) $(CPP_ALL) \
	$(CPP_BINS_CHECK)
