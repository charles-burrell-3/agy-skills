---
name: flask-project
description: >-
  Use this skill whenever creating, scaffolding, or updating a Flask web
  application. Depends on python-project (must be read and applied first, which
  in turn requires project-standards). Enforces Flask application structure,
  Bootstrap-first responsive CSS with light and dark themes (desktop and mobile
  friendly), maximum reuse of Jinja2 templates and macros, and SQLAlchemy for
  all database CRUD interactions.
---

# Flask Project Standards

## Prerequisite (Required Dependency)
Before proceeding with any steps in this skill, you **MUST** first read and apply the **[python-project](../python-project/SKILL.md)** skill (which itself requires **[project-standards](../project-standards/SKILL.md)** first). Apply the skills in order: `project-standards` → `python-project` → `flask-project`.

## 1. Flask Application Structure
- Use the **Application Factory** pattern (`create_app(test_config=None)`) and organize routes with **Blueprints**.
- Manage dependencies with `uv` (e.g., `uv add flask flask-sqlalchemy` or `sqlalchemy`).
- Organize templates and static assets cleanly inside the package:
  ```text
  src/<package_name>/
  ├── __init__.py          # create_app() factory
  ├── models.py            # SQLAlchemy models
  ├── routes/              # Flask Blueprints
  ├── templates/
  │   ├── base.html        # Master layout (Bootstrap, viewport, theme toggle)
  │   ├── macros/          # Reusable Jinja2 macros (forms, cards, alerts, tables)
  │   └── ...
  └── static/
      ├── css/             # Minimal custom CSS overrides & theme variables
      └── js/              # Minimal JS (e.g., light/dark theme switcher)
  ```
- Configure the `Makefile` `run` target to start the local Flask server via `uv`, e.g.:
  ```makefile
  run:
  	uv run flask --app <package_name> run --debug
  ```

## 2. Database CRUD with SQLAlchemy
- Use **SQLAlchemy** (or `Flask-SQLAlchemy`) for **all** database schema definitions and CRUD (Create, Read, Update, Delete) operations.
- Define clean declarative models with appropriate constraints and relationships; avoid raw SQL for standard CRUD.
- Handle transactions cleanly (commit on success, rollback on failure).
- Support overriding `SQLALCHEMY_DATABASE_URI` in `create_app(test_config=...)` so `pytest` can run against an isolated test database (e.g., `sqlite:///:memory:`).

## 3. Jinja2 Templates & Macros
- Utilize **Jinja2 template inheritance** (`extends "base.html"`, `{% block %}`) across all pages.
- Utilize **Jinja2 macros** (`templates/macros/*.html`) to the maximum extent possible for repeated UI patterns, including:
  - Form fields, validation feedback, and submit buttons
  - Flash messages / alerts
  - Cards, tables, pagination controls, modals, and action buttons
- Avoid duplicating HTML across templates; factor shared markup into macros or `{% include %}` partials.

## 4. Bootstrap CSS, Light/Dark Themes & Responsive Design
- **Bootstrap First**: Use **Bootstrap 5** classes and components as much as possible. Write custom CSS only when Bootstrap utilities cannot achieve the requirement.
- **Light & Dark Themes**:
  - Use Bootstrap's native color mode attribute (`data-bs-theme="light"` / `data-bs-theme="dark"` on `<html>`).
  - Provide a visible theme switcher in the navbar that persists the user's preference in `localStorage` and defaults to the OS preference (`prefers-color-scheme`).
  - Ensure any custom CSS uses Bootstrap CSS variables (e.g., `var(--bs-body-bg)`, `var(--bs-body-color)`, `var(--bs-border-color)`) or `[data-bs-theme="dark"]` selectors so both themes have readable contrast.
- **Desktop & Mobile Responsiveness**:
  - Include `<meta name="viewport" content="width=device-width, initial-scale=1">` in `base.html`.
  - Use Bootstrap's responsive grid (`container`, `row`, `col-12`, `col-md-*`, `col-lg-*`), collapsible navbar (`navbar-expand-lg`), responsive tables (`table-responsive`), and mobile-friendly spacing/tap targets so every page is easily viewable on both desktop and mobile screens.

## 5. Testing (`pytest`)
- Test Flask routes, rendered templates, and all SQLAlchemy CRUD paths using `app.test_client()` and isolated DB fixtures in `pytest`.
- Maintain the **>= 80%** code coverage requirement from `project-standards`.

## 6. Validation Checklist
- [ ] Flask app uses the application factory pattern with Blueprints and runs locally via `make run`.
- [ ] All database CRUD interactions use SQLAlchemy models and sessions.
- [ ] Templates extend `base.html` and extract reusable UI components into Jinja2 macros.
- [ ] UI styling relies on Bootstrap 5 with minimal custom CSS.
- [ ] Light and dark themes both render cleanly with a working theme toggle.
- [ ] Pages are responsive and usable on both desktop and mobile viewports.
- [ ] `make test` passes with **>= 80%** coverage and `make lint` passes cleanly.
