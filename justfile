default: build

@build:
    uv build --clear

@format:
    uv run ruff check --fix
    uv run ruff format

@lint:
    uv run ruff check
    uv run ruff format --check
    uv run rstcheck README.rst

@test:
    uv run pytest --cov=./makenew_pypackage

@watch:
    uv run watchfiles --filter python --ignore-paths tmp "pytest --testmon"

@version:
    git add pyproject.toml uv.lock
    git commit --message "$(uv version --short)"
    git tag --sign "v$(uv version --short)" --message "$(uv version --short)"
    git push --follow-tags
