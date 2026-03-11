---
name: new-api
description: Scaffold a new API resource with router, schemas, and tests
disable-model-invocation: true
---

Create a new API resource named `$ARGUMENTS` under `src/api/`.

Use the api-scaffolder agent to:
1. Create `src/api/$ARGUMENTS/` with router, schemas, service, and `__init__.py`
2. Create a matching test file in `tests/api/`
3. Verify the new files pass `uv run ruff check .`
4. Verify tests pass with `uv run pytest tests/api/test_$ARGUMENTS.py`
