<!--
  Per-language example: a Python project CLAUDE.md.
  Shows commands + conventions a model needs to work in a typical Python repo.
  Copy to <repo>/CLAUDE.md and replace the angle-bracket bits.
-->

# Project: <name>

<One line: what this service/library does.>

- **Python:** <e.g. 3.12> (see `pyproject.toml`)
- **Package manager:** <pip / poetry / uv>
- **Entry point:** `<src/pkg/__main__.py or app.py>`

## Critical rules

- **NEVER** push or open a PR without me asking.
- **NEVER** commit secrets or `.env`. Config comes from env vars / a secrets manager.
- Don't add a dependency without asking — prefer the standard library.

## Commands

```bash
# Setup
<uv sync | poetry install | pip install -e ".[dev]">

# Test (run before claiming anything works)
pytest                      # whole suite
pytest path/to/test.py -k name   # single test

# Quality
ruff check .                # lint
ruff format .               # format
mypy src                    # type-check
```

## Conventions

- **Style:** PEP 8 via `ruff`; type hints on public functions; `mypy` clean.
- **Tests:** `pytest`, tests mirror the package layout under `tests/`.
- **Imports:** absolute imports within the package.
- **Commits:** `TICKET-ID Short description`; branch off `main`.

## Architecture notes

- <e.g. "HTTP layer in `api/`, domain logic in `core/`, no business logic in route handlers.">
- <e.g. "DB access only through `repositories/`; don't write raw SQL in services.">

## Gotchas

- <e.g. "Migrations must be generated with `alembic revision --autogenerate` and reviewed by hand.">
