---
name: new-module
description: Scaffold a new feature module with proper structure
disable-model-invocation: true
---

Create a new module named `$ARGUMENTS` under `src/modules/`.

Use the module-scaffolder agent to:
1. Create `src/modules/$ARGUMENTS/` with `__init__.py` and a starter service file
2. Create a matching test file in `tests/`
3. Verify the new files pass `uv run ruff check .`
4. Verify tests pass with `uv run pytest tests/test_$ARGUMENTS.py`
