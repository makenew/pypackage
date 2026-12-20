ARG VARIANT="3"

FROM mcr.microsoft.com/devcontainers/python:${VARIANT}

ARG POETRY_VERSION="2.5.3"
ARG POETRY_SRC="https://install.python-poetry.org"

RUN apt-get update \
 && apt-get install --yes --no-install-recommends just \
 && rm -rf /var/lib/apt/lists/*

USER vscode
WORKDIR /home/vscode

RUN curl -fsSL -o install-poetry.py "${POETRY_SRC}" \
 && python install-poetry.py --version "$POETRY_VERSION" \
 && rm install-poetry.py

RUN mkdir -p .config/git \
 && echo ".vscode/*" >> .config/git/ignore \
 && echo "*.code-workspace" >> .config/git/ignore \
 && echo ".history/" >> .config/git/ignore
