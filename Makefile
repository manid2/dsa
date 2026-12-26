# ============================================================================
# Default targets
# ============================================================================
all: check

# `tests` is an alias for `check` (Unix convention): lint, build & run tests
# once each, no repetition.
tests: check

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

# tests-<subdir>: run only the subdir's tests
$(TESTS_SUB_DIRS):
	$(MAKE) -C $(@:tests-%=%) tests

# check-<subdir>: lint, build & run the subdir's tests (each once)
$(CHECK_SUB_DIRS):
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
check: $(CHECK_SUB_DIRS)

clean: $(CLEAN_SUB_DIRS)
	rm -rf $(VENV_DIR)

format: $(FORMAT_SUB_DIRS)

lint: $(LINT_SUB_DIRS)

tags:
	./mktags

.PHONY: venv all tests check clean format lint tags $(SUB_DIRS) $(CLEAN_SUB_DIRS)\
	$(TESTS_SUB_DIRS) $(CHECK_SUB_DIRS) $(FORMAT_SUB_DIRS) $(LINT_SUB_DIRS)\
	$(CPP_ALL) $(CPP_BINS_CHECK)
