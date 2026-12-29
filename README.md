# agy-skills

# Details

## Version
v1.0.0 (Anansi)

## Developer
Charles Burrell

## Email
deltafront@gmail.com

## Purpose
Central repository for personal Antigravity (`agy`) agent skills. Stores reusable workflow and standards skills under `skills/` and provides a `Makefile` to validate them and sync copies into `~/.gemini/config/skills/` for global use across all projects.

### Included Skills
- **`commit-push-pr`** — Stage changes safely, create a git commit, push the branch, and open a pull request in the browser.
- **`project-standards`** — Enforce standard project setup (GitHub repo, `pre-push` branch-naming git hook, unit tests with 80% coverage, Makefile, structured `README.md`, and `CHANGELOG.md`).
- **`python-project`** — Python project conventions using `uv`, `pytest` (`pytest-cov`), and `ruff`.
- **`flask-project`** — Flask application structure, Bootstrap-first light/dark themes, reusable Jinja2 templates/macros, and SQLAlchemy CRUD.
- **`version-names`** — Read unused version names from a file, mark them as `[USED]`, include `#` comments as `CHANGELOG.md` context, and update `README.md`, `CHANGELOG.md`, and git tag messages.
- **`todo-runner`** — Discover `TODO` statements across files and/or tasks in `todo.txt`, complete them, and erase completed `TODO` tags and `todo.txt` entries once done.

# Development

## Prerequisites
- Git
- `make` and `rsync` (included on macOS)

## Setup and Installation
1. Clone this repository:
   ```bash
   git clone https://github.com/charles-burrell-3/agy-skills.git ~/Projects/agy-skills
   cd ~/Projects/agy-skills
   ```
2. Install/sync the skills into your global Antigravity config (`~/.gemini/config/skills/`) and enable git hooks:
   ```bash
   make update
   ```

## Git Hooks & Branch Naming
This repository includes a version-controlled `pre-push` hook in `.githooks/pre-push` that prevents pushing branches whose names do not match:

```regex
^(feature|fix|documentation|cleanup)\/[a-z0-9._-]+$
```

- **Enable hooks**: Run `make hooks` (also executed automatically by `make update`), which sets `git config core.hooksPath .githooks` and ensures `.githooks/pre-push` is executable.
- **Valid branch examples**: `feature/add-hooks`, `fix/typo-in-readme`, `documentation/update-changelog`, `cleanup/remove-unused`.
- **Allowed non-branch operations**: Tag pushes (`refs/tags/*`) and remote branch deletions are permitted.

## Running locally
List all skills tracked in this repository:
```bash
make run
```

Validate all skill definitions and frontmatter:
```bash
make test
```

## Make Targets

| Target | Purpose |
| :--- | :--- |
| `install` | Sync all skills in `skills/` to `~/.gemini/config/skills/` |
| `update` | Sync skills globally and configure local git hooks (`install` + `hooks`) |
| `hooks` | Configure Git `core.hooksPath` to `.githooks` and make hooks executable |
| `run` | List all skills defined in this repository |
| `test` | Run validation checks across all skill definitions |
| `lint` | Verify every `skills/<name>/SKILL.md` has valid frontmatter (`name` matching folder and `description`) |
