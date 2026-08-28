#!/usr/bin/env bash
# Install Ollama on Raspberry Pi OS (arm64).
set -euo pipefail

if command -v ollama >/dev/null 2>&1; then
  echo "Ollama already installed: $(ollama --version || true)"
  exit 0
fi

echo "==> Installing Ollama"
curl -fsSL https://ollama.com/install.sh | sh

echo "==> Enabling service (if present)"
sudo systemctl enable --now ollama 2>/dev/null || true

ollama --version
echo "Done. Try: ollama pull llama3.2:1b"
