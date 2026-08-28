#!/usr/bin/env bash
# Backup Open WebUI volume and selected configs.
# Usage: ./scripts/backup.sh [destination-dir]
set -euo pipefail

DEST="${1:-$HOME/backups/pi-ai}"
STAMP="$(date +%Y%m%d-%H%M%S)"
mkdir -p "$DEST"
OUT="$DEST/pi-private-ai-$STAMP"
mkdir -p "$OUT"

echo "==> Backing up to $OUT"

if command -v docker >/dev/null 2>&1; then
  if docker volume inspect open-webui >/dev/null 2>&1; then
    echo "==> Open WebUI volume (open-webui)"
    docker run --rm \
      -v open-webui:/data:ro \
      -v "$OUT:/backup" \
      alpine tar czf /backup/open-webui-data.tar.gz -C /data .
  elif docker volume inspect open_webui_data >/dev/null 2>&1; then
    echo "==> Open WebUI volume (open_webui_data)"
    docker run --rm \
      -v open_webui_data:/data:ro \
      -v "$OUT:/backup" \
      alpine tar czf /backup/open-webui-data.tar.gz -C /data .
  else
    echo "No known Open WebUI Docker volume found (skipped)"
  fi
else
  echo "Docker not installed (skipped UI volume)"
fi

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$OUT/configs"
cp -a "$REPO_ROOT/docker/.env.example" "$OUT/configs/" 2>/dev/null || true
cp -a "$REPO_ROOT/docker/"*.yml "$OUT/configs/" 2>/dev/null || true
if [[ -f "$REPO_ROOT/docker/.env" ]]; then
  echo "NOTE: docker/.env exists locally — copy manually if you need it (not auto-archived)."
fi

if [[ -d "$HOME/.ollama" ]]; then
  echo "==> Archiving Ollama metadata (models may be large — using lightweight copy of manifests if present)"
  mkdir -p "$OUT/ollama"
  # Full model backup can be huge; record tree only by default
  (cd "$HOME/.ollama" && find . -maxdepth 3 -type f | head -n 200) > "$OUT/ollama/file-index.txt" || true
fi

tar -czf "$OUT.tar.gz" -C "$DEST" "$(basename "$OUT")"
rm -rf "$OUT"
echo "Created $OUT.tar.gz"
echo "Store this archive on encrypted external media if it may contain chat history."
