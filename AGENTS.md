# AGENTS.md

## Repository Overview

- Open Data Structures & Algorithms (DSA) practice repository designed for
  mastering algorithms, solving LeetCode/online assessment problems, and
  preparing for software engineering interviews.
- **Primary Language (`cpp/`):** Write all standard DSA implementations in
  **C++20**.
- **Language-Specific Exceptions (`c/`, `python3/`):** Use `c/` or `python3/`
  only for code or idioms specific to C or Python.

## C++20 Coding Standards

- **Standalone Single-File Targets:** Every `.cpp` file must compile and run
  independently with zero external dependencies using C++20 / STL (`g++ >= 13`,
  supporting `std::format()`).
- **Formatting:** Follow `.clang-format` and run `make
  <path/to/target>-format` after edits.
- **Agent Instructions:** Keep all agent rules in `AGENTS.md`; do not create
  `CLAUDE.md` or `.claude/`.

## Custom Test Framework Rules

- Use the repository's single-header test framework (locate its header and
  macros via `xerj_def`):
  - Register tests with `TEST()` and initialize `main()` with
    `INIT_TEST_MAIN()`.
  - Assert with `CHECK_EQ()`, `SUCCESS()`, and `FAIL()`. Add `to_string()`
    overloads or `SET_CUSTOM_FAIL_MSG()` for custom types.
  - Control debug formatting with `SHOW_OUTPUT()`, `SET_IO()`, and
    `RESET_IO()`.
- **Required Output Format:**
  - Default execution must output one summary line: `Executed M
    implementations with N tests.`
  - Detailed per-test output must only print when `SHOW_TEST_OUTPUT=1` is
    enabled.

## Build & Verification Commands

- Build binary: `make cpp/<topic>/<name>`
- Run tests: `make cpp/<topic>/<name>-check`
- Debug test output: `SHOW_TEST_OUTPUT=1 make cpp/<topic>/<name>-check`
- Format code: `make cpp/<topic>/<name>-format`
- Build docs: `make docs`

## XERJ & Search-First Workflow

- Before writing or modifying code, query XERJ (`xerj_code_search` and
  `xerj_def`) to find existing problem implementations, helper headers, and
  custom test framework macros.
- Store reusable patterns, header paths, and build notes in XERJ memory
  (`xerj_memory_store`).
