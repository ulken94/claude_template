init:
	uv sync
	uv run pre-commit install

format:
	uv run ruff check --fix .
	uv run ruff format .

lint:
	uv run ruff check .
	uv run mypy .

test:
	uv run pytest
	
run:
	uv run python -m src.main

gdoc:
	uv run mkdocs serve $(ARGS)

gdoc-build:
	uv run mkdocs build $(ARGS)

