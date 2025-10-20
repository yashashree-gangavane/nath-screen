FROM mcr.microsoft.com/vscode/devcontainers/java:0-17
ARG NODE_VERSION=18

USER root
RUN apt-get update \
  && apt-get install -y --no-install-recommends \
     curl gnupg2 ca-certificates build-essential git unzip jq maven docker.io docker-compose \
  && curl -fsSL "https://deb.nodesource.com/setup_${NODE_VERSION}.x" | bash - \
  && apt-get update \
  && apt-get install -y --no-install-recommends nodejs \
  # remove any Debian 'yarn/cmdtest' conflict if present (safe to run)
  && apt-get remove -y cmdtest yarn || true \
  # enable corepack and activate yarn (recommended)
  && corepack enable \
  && corepack prepare yarn@stable --activate \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace
USER vscode
ENV PATH=/home/vscode/.npm-global/bin:$PATH
