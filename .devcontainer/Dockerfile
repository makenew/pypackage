ARG VARIANT="3"

FROM mcr.microsoft.com/devcontainers/python:${VARIANT}

ARG UV_VERSION="0.14.0"

RUN apt-get update \
 && apt-get install --yes --no-install-recommends just \
 && rm -rf /var/lib/apt/lists/*

USER vscode
WORKDIR /home/vscode

RUN curl --fail --silent --show-error --location --output install-uv.sh "https://astral.sh/uv/${UV_VERSION}/install.sh" \
 && UV_NO_MODIFY_PATH=1 sh install-uv.sh \
 && rm install-uv.sh

RUN mkdir -p .config/git \
 && echo ".vscode/*" >> .config/git/ignore \
 && echo "*.code-workspace" >> .config/git/ignore \
 && echo ".history/" >> .config/git/ignore
