#!/usr/bin/env bash
# Pull recommended starter models.
# Usage: ./scripts/pull-models.sh [cpu|hat]
set -euo pipefail

MODE="${1:-cpu}"

pull_cpu() {
  command -v ollama >/dev/null 2>&1 || { echo "ollama not found"; exit 1; }
  local models=(
    "llama3.2:1b"
    "qwen2.5:1.5b"
    "qwen2.5-coder:1.5b"
  )
  for m in "${models[@]}"; do
    echo "==> ollama pull $m"
    ollama pull "$m"
  done
}

pull_hat() {
  local base="${HAILO_OLLAMA_URL:-http://127.0.0.1:8000}"
  echo "==> Listing Hailo models at $base"
  curl --silent "$base/hailo/v1/list" || {
    echo "Could not reach hailo-ollama. Is it running?"
    exit 1
  }
  echo
  # Names vary by GenAI package version — edit to match /hailo/v1/list
  local models=(
    "llama3.2:1b"
    "qwen2.5-coder:1.5b"
    "qwen2.5-instruct:1.5b"
    "deepseek_r1:1.5b"
  )
  for m in "${models[@]}"; do
    echo "==> pull $m"
    curl --silent "$base/api/pull" \
      -H 'Content-Type: application/json' \
      -d "{\"model\": \"$m\", \"stream\": true}" || true
    echo
  done
}

case "$MODE" in
  cpu) pull_cpu ;;
  hat|hailo) pull_hat ;;
  *)
    echo "Usage: $0 [cpu|hat]"
    exit 1
    ;;
esac

echo "Done."
