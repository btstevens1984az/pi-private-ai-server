#!/usr/bin/env bash
# Quick health check for Pi Private AI Server services.
set -euo pipefail

ok() { printf '  [OK]  %s\n' "$1"; }
bad() { printf '  [!!]  %s\n' "$1"; }

echo "== Pi Private AI Server healthcheck =="
echo "Host: $(hostname) | $(date -Is)"
echo

echo "Memory:"
free -h | sed 's/^/  /'
echo

if command -v vcgencmd >/dev/null 2>&1; then
  echo "Thermal: $(vcgencmd measure_temp)"
else
  echo "Thermal: vcgencmd not available"
fi
echo

if curl -sf http://127.0.0.1:11434/api/tags >/dev/null 2>&1; then
  ok "Ollama responding on :11434"
else
  bad "Ollama not responding on :11434 (CPU path)"
fi

if curl -sf http://127.0.0.1:8000/hailo/v1/list >/dev/null 2>&1; then
  ok "hailo-ollama responding on :8000"
elif curl -sf http://127.0.0.1:8000/api/tags >/dev/null 2>&1; then
  ok "Inference API responding on :8000"
else
  bad "hailo-ollama not responding on :8000 (HAT path)"
fi

if curl -sf -o /dev/null http://127.0.0.1:8080/ 2>/dev/null; then
  ok "Open WebUI seems up on :8080"
elif curl -sf -o /dev/null http://127.0.0.1:3000/ 2>/dev/null; then
  ok "Open WebUI seems up on :3000"
else
  bad "Open WebUI not detected on :8080 or :3000"
fi

if command -v docker >/dev/null 2>&1; then
  echo
  echo "Docker containers:"
  docker ps --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}' | sed 's/^/  /' || true
fi

if [[ -e /dev/hailo0 ]]; then
  ok "/dev/hailo0 present"
else
  bad "/dev/hailo0 missing (OK if CPU-only build)"
fi

echo
echo "Done."
