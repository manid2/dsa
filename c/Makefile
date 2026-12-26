# ============================================================================
# Default targets
# ============================================================================
all: tests check

# ============================================================================
# Variables & source file targets
# ============================================================================
include ../mk/common.mk
include ../mk/venv.mk

CC ?= cc
CFLAGS ?= -Wall -Wextra -Iincludes

BUILD_DIR:=build

SRCS:=$(shell $(GIT_LS) -- '**/*.c')
BINS:=$(patsubst %.c,$(BUILD_DIR)/%,$(SRCS:.c=))

$(BINS): %: $(BUILD_DIR)/%.o
	$(Q)$(CC) $(CFLAGS) -o $(BUILD_DIR)/$@ $(BUILD_DIR)/$*.o

$(BUILD_DIR)/%.o: %.c
	$(Q)mkdir -p $(@D)
	$(Q)$(CC) $(CFLAGS) -c -o $@ $<

# ============================================================================
# Top level targets
# ============================================================================
tests: $(BINS)
	$(Q)for bin in $(BINS); do ./$(BUILD_DIR)/$$bin; done

lint: venv
	$(VENV_ACTIVATE) pre-commit run clang-format --all-files

# check: lint, then build & run tests
check: lint tests

clean:
	rm -rf $(BUILD_DIR)

format: venv
	$(VENV_ACTIVATE) pre-commit run clang-format --all-files

.PHONY: tests check clean format lint venv
