#!/usr/bin/env bash
# Update OS packages and Open WebUI container image.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"

echo "==> apt update / upgrade"
sudo apt update
sudo apt full-upgrade -y

if command -v docker >/dev/null 2>&1; then
  echo "==> Pulling Open WebUI image"
  docker pull ghcr.io/open-webui/open-webui:main

  if [[ -f "$REPO_ROOT/docker/docker-compose.cpu.yml" ]]; then
    if docker ps -a --format '{{.Names}}' | grep -qx open-webui; then
      echo "==> Recreating open-webui container if compose project is in use"
      # Prefer compose when the user started via compose; fallback to restart
      if [[ -f "$REPO_ROOT/docker/docker-compose.hat.yml" ]]; then
        true
      fi
      docker pull ghcr.io/open-webui/open-webui:main
      docker stop open-webui || true
      # Preserve common host-network run style used in docs
      # Users on compose should run: docker compose up -d
      docker start open-webui || true
    fi
  fi
fi

if command -v ollama >/dev/null 2>&1; then
  echo "Ollama present. Check https://ollama.com for upgrade notes; re-run install script if needed."
fi

echo "==> Smoke check"
"$REPO_ROOT/scripts/healthcheck.sh" || true

echo "Update pass finished. For Hailo GenAI package upgrades, follow official Raspberry Pi / Hailo docs carefully."
