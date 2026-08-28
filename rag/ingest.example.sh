#!/usr/bin/env bash
# Minimal RAG ingest sketch — customize for your embedding stack.
# Usage: ./ingest.example.sh /path/to/docs
set -euo pipefail

SRC="${1:-}"
if [[ -z "$SRC" || ! -d "$SRC" ]]; then
  echo "Usage: $0 /path/to/docs"
  exit 1
fi

DEST="${HOME}/private-ai/rag-staging"
mkdir -p "$DEST"

echo "==> Copying text-like files to $DEST"
find "$SRC" -type f \( \
  -iname '*.md' -o -iname '*.txt' -o -iname '*.pdf' -o -iname '*.rst' \
\) -print0 | while IFS= read -r -d '' f; do
  rel="${f#$SRC/}"
  mkdir -p "$DEST/$(dirname "$rel")"
  cp -a "$f" "$DEST/$rel"
  echo "  + $rel"
done

cat <<EOF

Staging complete.

Next steps (choose one):
  1) Upload files via Open WebUI knowledge/documents UI
  2) Point your LangChain/LlamaIndex script at $DEST
  3) Start Chroma: docker compose -f rag/docker-compose.rag.yml up -d

Remember: embeddings + vector DB usually run on CPU even if the LLM uses AI HAT+ 2.
EOF
