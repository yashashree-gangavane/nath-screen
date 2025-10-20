#!/usr/bin/env bash
set -e

echo "==> Starting dev setup..."

# 1) ensure mvn/gradle present (we assume maven)
mvn -version || true
node -v || true
yarn -v || true

# 2) start postgres via docker-compose (so DB is available for JHipster)
if ! docker ps --format '{{.Names}}' | grep -q postgres; then
  echo "Starting postgres (docker-compose up -d)..."
  docker-compose up -d
else
  echo "Postgres already running."
fi

# 3) install recommended Java & JHipster tools if missing
if ! command -v jhipster >/dev/null 2>&1; then
  echo "Installing jhipster CLI"
  npm install -g generator-jhipster@latest yo
fi

echo "Dev setup complete. You can run 'jhipster' in /workspace to generate an app."
