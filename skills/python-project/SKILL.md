---
name: python-project
description: >-
  Use this skill whenever creating, scaffolding, building, testing, or updating
  a Python project. Depends on project-standards (must be read and applied
  first). Enforces Python project conventions using uv for environment
  management and builds, pytest (with pytest-cov) for unit testing and 80%
  coverage enforcement, and ruff for linting.
---

# Python Project Standards (`uv` + `pytest`)

## Prerequisite (Required Dependency)
Before proceeding with any steps in this skill, you **MUST** first read and apply the **[project-standards](../project-standards/SKILL.md)** skill. All requirements from `project-standards` run first; the Python-specific conventions below build on top of them.

## 1. Project Setup & Dependency Management (`uv`)
- Use **`uv`** for Python version management, virtual environments, dependency resolution, and building.
- Manage metadata and dependencies in `pyproject.toml` and commit `uv.lock` to version control.
- Pin the target Python version in `.python-version` and `requires-python` in `pyproject.toml`.
- Prefer a `src/` layout:
  ```text
  <project>/
  ├── pyproject.toml
  ├── uv.lock
  ├── .python-version
  ├── Makefile
  ├── README.md
  ├── CHANGELOG.md
  ├── src/<package_name>/
  │   └── __init__.py
  └── tests/
      └── test_*.py
  ```
- Install runtime dependencies with `uv add <package>` and dev dependencies with `uv add --dev pytest pytest-cov ruff`.
- Build packages/distributions using `uv build`.

## 2. Unit Testing & Coverage (`pytest`)
- Write all unit tests under `tests/` using **`pytest`**.
- Measure coverage with `pytest-cov` and enforce at least **80% code coverage**.
- Configure defaults in `pyproject.toml`:
  ```toml
  [tool.pytest.ini_options]
  testpaths = ["tests"]
  addopts = "--cov=src --cov-report=term-missing --cov-fail-under=80"
  ```
- Run tests via `uv run pytest`.

## 3. Linting & Formatting (`ruff`)
- Use `ruff` (managed as a `dev` dependency via `uv`) for linting and formatting checks:
  - Lint: `uv run ruff check .`
  - Format check: `uv run ruff format --check .`

## 4. Makefile Targets
Ensure the project `Makefile` uses `uv` and exposes at least these `.PHONY` targets (and document all of them in the `README.md` targets table):

```makefile
.PHONY: update run test lint build

update:
	uv sync

run:
	uv run python -m <package_name>

test:
	uv run pytest --cov=src --cov-report=term-missing --cov-fail-under=80

lint:
	uv run ruff check .
	uv run ruff format --check .

build:
	uv build
```

Replace `<package_name>` (or the `run` command) with the application's actual entry point or console script defined in `[project.scripts]`.

## 5. Validation Checklist
- [ ] `pyproject.toml`, `uv.lock`, and `.python-version` are present and valid.
- [ ] `make update` (`uv sync`) completes cleanly.
- [ ] `make lint` passes with zero warnings or errors.
- [ ] `make test` passes via `pytest` with **>= 80%** code coverage.
- [ ] `make build` (`uv build`) succeeds without errors.
- [ ] All `project-standards` requirements (`README.md` with Makefile table, `CHANGELOG.md`, GitHub repo setup) are satisfied.
