---
name: doc
description: Serve or build project documentation
disable-model-invocation: true
---

Handle documentation based on the argument:

- If `$ARGUMENTS` is "build": run `uv run mkdocs build`
- Otherwise: run `uv run mkdocs serve`

Report the output to the user.
