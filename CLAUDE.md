# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Python project using a flat layout. Python >= 3.12, managed with `uv`.

## Commands

| Task | Command |
|------|---------|
| Install/sync deps | `make init` |
| Run app | `make run` |
| Run tests | `make test` |
| Run single test | `uv run pytest tests/test_file.py::test_name` |
| Lint (ruff + mypy) | `make lint` |
| Format (ruff) | `make format` |
| Serve docs | `make gdoc` |
| Build docs | `make gdoc-build` |
| Run a tool script | `uv run python -m tools.<tool_name>` |

## Architecture

- **`src/`** — Application source code, entry point is `src/main.py` (run as `python -m src.main`)
  - `src/configs/` — Settings and path constants
  - `src/modules/` — Feature modules organized by domain
  - `src/api/` — API layer (routers, schemas, dependencies) if the project uses FastAPI/similar
  - `src/frontend/` — Frontend components if the project includes a web UI
- **`tests/`** — Pytest test suite, mirrors `src/` structure
- **`tools/`** — Standalone CLI scripts using argparse, run via `uv run python -m tools.<name>`
- **`docs/`** — MkDocs documentation with auto-generated API reference from docstrings

## Code Standards

- **Type hints**: Required on all public functions. mypy is configured in strict mode (except tests).
- **Docstrings**: Google-style convention, enforced by ruff rule `D`.
- **Line length**: 88 characters.
- **Ruff rules**: E, F, W, C90 (complexity), B, I (import sorting), D (docstrings), ANN (type annotations).
- **Tests**: Exempt from docstring, assertion, annotation, and magic-value lint rules.

## Extending the Project

### Adding a new module
Use `/new-module <name>` or the `module-scaffolder` agent to create `src/modules/<name>/` with proper structure, exports, and test file.

### Adding an API layer
Use `/new-api <name>` or the `api-scaffolder` agent to create API routers, schemas, and tests under `src/api/`.

### Adding frontend components
Use `/new-frontend <name>` or the `frontend-scaffolder` agent to scaffold frontend components with tests.

### Quality checks
- `/lint` — Run ruff + mypy
- `/check` — Full pipeline: format, lint, type-check, test
- `/doc` — Serve or build MkDocs documentation
