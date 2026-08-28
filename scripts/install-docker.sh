#!/usr/bin/env bash
# Install Docker Engine via the convenience script (good default on Pi OS).
# For Debian-repo installs matching Raspberry Pi AI docs, see docs/04.
set -euo pipefail

if command -v docker >/dev/null 2>&1; then
  echo "Docker already installed: $(docker --version)"
  exit 0
fi

echo "==> Installing Docker"
curl -fsSL https://get.docker.com | sh

echo "==> Adding $USER to docker group"
sudo usermod -aG docker "$USER"

echo "Docker installed. Log out/in or run: newgrp docker"
echo "Test with: docker run --rm hello-world"
