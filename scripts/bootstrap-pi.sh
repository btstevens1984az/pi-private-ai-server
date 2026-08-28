#!/usr/bin/env bash
# Bootstrap a fresh Raspberry Pi OS install for Pi Private AI Server.
set -euo pipefail

echo "==> Updating apt indexes and packages"
sudo apt update
sudo apt full-upgrade -y

echo "==> Installing useful base packages"
sudo apt install -y \
  curl \
  wget \
  git \
  ca-certificates \
  gnupg \
  lsb-release \
  htop \
  vim \
  unzip

if command -v rpi-eeprom-update >/dev/null 2>&1; then
  echo "==> Checking EEPROM updates"
  sudo rpi-eeprom-update -a || true
fi

echo "==> System snapshot"
uname -a
free -h
df -h /

echo
echo "Bootstrap complete."
echo "Next:"
echo "  CPU path:  ./scripts/install-ollama.sh && ./scripts/install-docker.sh"
echo "  HAT path:  follow docs/04-ai-hat-plus-2-setup.md"
