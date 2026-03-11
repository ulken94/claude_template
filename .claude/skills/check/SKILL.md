---
name: check
description: Run full pre-commit validation (format, lint, test)
disable-model-invocation: true
---

Run the full validation pipeline in order:

1. `uv run ruff check --fix .` and `uv run ruff format .` — auto-fix formatting
2. `uv run ruff check .` — verify no remaining lint issues
3. `uv run mypy .` — type checking
4. `uv run pytest` — run tests with coverage

If any step fails, stop and report the issue. If all steps pass, confirm the project is clean and ready to commit.
