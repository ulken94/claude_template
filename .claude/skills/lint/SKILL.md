---
name: lint
description: Run linting and auto-fix issues
disable-model-invocation: true
---

Run the project linter and auto-fix any issues:

1. Run `uv run ruff check .` to identify lint issues
2. If there are fixable issues, run `uv run ruff check --fix .` and `uv run ruff format .`
3. Run `uv run mypy .` for type checking
4. If issues remain after auto-fix, report them to the user with file paths and line numbers
5. If everything passes, confirm clean status
