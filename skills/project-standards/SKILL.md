---
name: project-standards
description: >-
  Use this skill whenever creating a new project, scaffolding a repository,
  adding new code, updating build/test tooling, or tagging a release. Enforces
  standard project requirements: GitHub repository setup, a pre-push git hook
  for branch naming, unit tests with an 80% code coverage target, a Makefile
  (update, run, test, lint, hooks), a structured README.md with a Makefile
  targets table, and a tag-based CHANGELOG.md.
---

# Project Standards

Follow these requirements for all projects created or maintained under this workspace.

## 1. GitHub Repository
- Initialize the project as a Git repository with an appropriate `.gitignore` for the language/framework.
- Prepare the repository for hosting on GitHub (set default branch to `main`, configure remote or create the repo via `gh repo create` when requested/authenticated).

## 2. Git Hooks (Branch Naming)
Create a version-controlled `pre-push` hook at `.githooks/pre-push` (executable via `chmod +x .githooks/pre-push`) that disallows pushing any branch whose name does not match:

```regex
^(feature|fix|documentation|cleanup)\/[a-z0-9._-]+$
```

Requirements for `.githooks/pre-push`:
- Validate only branch pushes (`refs/heads/*`); allow tag pushes (`refs/tags/*`) and branch deletions (`(delete)` / zero OID).
- Exit non-zero with a clear error message and valid branch name examples when a branch name does not match the regex.
- Configure Git to use `.githooks` via `git config core.hooksPath .githooks`, and expose a `hooks` target in `Makefile` (also invoked by `make update`) so contributors can activate hooks easily.
- Document the branch naming convention and hook activation command in `README.md`.

## 3. Unit Tests & Code Coverage (80% Target)
- Write unit tests covering all application code.
- Configure the test runner to measure code coverage and enforce a **minimum 80% coverage threshold** (for example, `pytest --cov=<pkg> --cov-report=term-missing --cov-fail-under=80` for Python, or equivalent coverage thresholds in other languages).
- Never skip or lower the 80% coverage requirement.

## 4. Makefile
Generate a `Makefile` at the project root with `.PHONY` declarations and, at minimum, the following targets:

| Target | Purpose |
| :--- | :--- |
| `update` | Install or update project dependencies, local environment, and git hooks |
| `run` | Run the application locally |
| `test` | Run the unit test suite and enforce the >=80% coverage target |
| `lint` | Run linters / static analysis checks against the codebase |
| `hooks` | Configure Git `core.hooksPath` to `.githooks` and ensure hooks are executable |

Add additional targets (e.g., `format`, `clean`, `help`) as needed, and ensure every target is documented in `README.md`.

## 5. README.md
Generate a base `README.md` at the project root using the following template structure:

```markdown
# Project Name

# Details

## Developer

## Email

## Purpose

# Development

## Prerequisites

## Setup and Installation

## Running locally

## Make Targets
```

Populate each section as follows:
- **`# Project Name`**: Replace with the actual project name.
- **`## Developer`** / **`## Email`**: Developer name and contact email.
- **`## Purpose`**: Description of the application, what it does, and its key capabilities.
- **`## Prerequisites`**: Required runtimes, tools, and system dependencies (with versions).
- **`## Setup and Installation`**: Step-by-step instructions to clone from GitHub, configure environment variables, and install dependencies (e.g., `make update`).
- **`## Running locally`**: Instructions for starting and using the application locally (e.g., `make run`).
- **`## Make Targets`**: A Markdown table listing **all** available `Makefile` targets and a concise description of each. Keep this table in sync whenever targets are added, renamed, or removed.

## 6. CHANGELOG.md
- Create a `CHANGELOG.md` at the project root (using [Keep a Changelog](https://keepachangelog.com/) format with semantic versioning).
- Whenever a new git tag/release is created, append/update `CHANGELOG.md` with a new version section (`## [vX.Y.Z] - YYYY-MM-DD`) summarizing the changes (Added, Changed, Fixed, Removed) before or as part of tagging the release.

## Validation Checklist
Before finishing a new project setup or major update, verify:
- [ ] Git repository is initialized with `.gitignore` and ready for GitHub.
- [ ] `.githooks/pre-push` exists, is executable, enforces `^(feature|fix|documentation|cleanup)\/[a-z0-9._-]+$`, and `core.hooksPath` is configured via `make hooks`.
- [ ] `make lint` succeeds with no errors.
- [ ] `make test` passes and reports **>= 80%** code coverage.
- [ ] `make update` and `make run` execute as documented.
- [ ] `README.md` follows the base template (`Details` and `Development` sections) and includes an accurate table of all `Makefile` targets under `## Make Targets`.
- [ ] `CHANGELOG.md` exists and is updated for any new tag.
