default: build

@build:
    uv build --clear
    uv run twine check --strict ./dist/*

@format:
    uv run ruff check --fix
    uv run ruff format

@lint:
    uv run ruff check
    uv run ruff format --check

@test:
    uv run pytest --cov=./makenew_pypackage

@watch:
    uv run watchfiles --filter python --ignore-paths tmp "pytest --testmon"

@version:
    git add pyproject.toml uv.lock
    git commit --message "$(uv version --short)"
    git tag --sign "v$(uv version --short)" --message "$(uv version --short)"
    git push --follow-tags
