.PHONY: setup test lint
setup: ; uv sync && uv run pre-commit install
test: ; uv run pytest -q
lint: ; uv run pre-commit run --all-files && uv run mypy src
