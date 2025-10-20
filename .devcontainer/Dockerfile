# Start from a proven devcontainer base
FROM mcr.microsoft.com/vscode/devcontainers/java:0-17

# Install Node and yarn
ARG NODE_VERSION=18
RUN su vscode -c "curl -fsSL https://deb.nodesource.com/setup_${NODE_VERSION}.x | bash -" \
 && apt-get update && apt-get install -y nodejs build-essential \
 && npm install -g yarn

# Install Maven (if not present) and other tools
RUN apt-get update && apt-get install -y maven git unzip jq

# Install JHipster CLI globally
RUN npm install -g generator-jhipster@latest yo

# Add docker CLI (so you can run docker-compose inside codespace if needed)
RUN apt-get install -y docker.io docker-compose

# Create workspace
WORKDIR /workspace

# add non-root user vscode already exists in base images
USER vscode
