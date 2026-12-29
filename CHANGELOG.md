# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [v1.1.0] - 2026-12-29 (Baal)

> *Baal — Ancient Canaanite storm and fertility god associated with rain and agriculture.*

### Added
- Added `.githooks/pre-push` git hook to enforce branch naming matching `^(feature|fix|documentation|cleanup)\/[a-z0-9._-]+$`.
- Added `hooks` target to `Makefile` to configure `core.hooksPath` and wired it into `make update`.

### Changed
- Updated `project-standards` skill and `README.md` to require and document the `pre-push` branch-naming git hook.

## [v1.0.0] - 2026-12-23 (Anansi)

> *Anansi — West African trickster spider god associated with stories, wisdom, and cunning.*

### Added
- Initial repository structure with `Makefile`, `README.md`, `.gitignore`, and `CHANGELOG.md`.
- Added global skills: `commit-push-pr`, `project-standards`, `python-project`, and `flask-project`.
- Added `version-names` skill for reading version names from a file, marking used entries, using `#` inline comments as changelog context, and updating `README.md`, `CHANGELOG.md`, and git tag messages.
- Added `todo-runner` skill for discovering `TODO` statements and `todo.txt` tasks, completing them, and erasing completed tags and entries.
