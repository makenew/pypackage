default: build

@build:
    rm -rf dist
    poetry build

@format:
    poetry run ruff check --fix
    poetry run ruff format

@lint:
    poetry run ruff check
    poetry run ruff format --check
    poetry run rstcheck README.rst

@test:
    poetry run pytest --cov=./makenew_pypackage

@watch:
    poetry run watchfiles --filter python --ignore-paths tmp "pytest --testmon"

@version:
    git add pyproject.toml
    git commit --message "$(poetry version --short)"
    git tag --sign "v$(poetry version --short)" --message "$(poetry version --short)"
    git push --follow-tags
