markdown_lint:
	markdownlint --disable MD013 MD033 MD041 --fix . --ignore CODE_OF_CONDUCT.md

check:
	uv run pyrefly check
	uv run ruff check
	uv run ruff format --check

format:
	uv run ruff check --fix
	uv run ruff format

install:
	uv sync --locked --all-groups --all-extras

precommit_install:
	uv run pre-commit install

install_all: install precommit_install

build:
	uv build --no-sources

update:
	uvx --from python-update-checker@1.5.0 --exclude-newer "21 days" puc update pyproject.toml
	uv sync --upgrade --all-groups --all-extras

test: check
	uv run pytest -vv --cov=./ --cov-report html --cov-report=lcov --cov-branch -n auto
