# 03 — CPU path: Ollama + Open WebUI

This is the **Quick Start** path: no AI HAT required.

## Prerequisites

- Pi 5 8 GB+ with Active Cooler  
- Updated Raspberry Pi OS 64-bit  
- Network access to pull models (once)  

## Install Ollama

```bash
curl -fsSL https://ollama.com/install.sh | sh
ollama --version
```

Or use the repo helper:

```bash
./scripts/install-ollama.sh
```

### Allow LAN API access (optional)

Only on trusted networks:

```bash
sudo mkdir -p /etc/systemd/system/ollama.service.d
sudo tee /etc/systemd/system/ollama.service.d/override.conf >/dev/null <<'EOF'
[Service]
Environment="OLLAMA_HOST=0.0.0.0:11434"
Environment="OLLAMA_MAX_LOADED_MODELS=1"
Environment="OLLAMA_NUM_PARALLEL=1"
EOF
sudo systemctl daemon-reload
sudo systemctl restart ollama
```

## Pull starter models

```bash
ollama pull llama3.2:1b
ollama pull qwen2.5:1.5b
ollama pull qwen2.5-coder:1.5b
```

Or:

```bash
./scripts/pull-models.sh cpu
```

Test:

```bash
ollama run llama3.2:1b "Summarize what a private local LLM server is in one sentence."
```

## Install Docker

```bash
./scripts/install-docker.sh
# or: curl -fsSL https://get.docker.com | sh
sudo usermod -aG docker $USER
newgrp docker
docker run --rm hello-world
```

## Run Open WebUI (host networking)

Simplest on a single Pi — UI reaches Ollama on localhost:

```bash
docker run -d \
  --name open-webui \
  --network=host \
  -v open-webui:/app/backend/data \
  -e OLLAMA_BASE_URL=http://127.0.0.1:11434 \
  --restart always \
  ghcr.io/open-webui/open-webui:main
```

Watch startup (can take ~1 minute):

```bash
docker logs -f open-webui
```

Browse to `http://<pi-ip>:8080` and create the **first admin user**.

## Compose alternative

```bash
cd docker
cp .env.example .env
docker compose -f docker-compose.cpu.yml up -d
```

See [05 — Docker deployment](05-docker-deployment.md).

## Memory tips

- Load **one** model at a time (`OLLAMA_MAX_LOADED_MODELS=1`)  
- Prefer 1B–1.5B quantized models  
- Close unused containers  
- Put models on NVMe/USB SSD when possible  

## Verify

```bash
./scripts/healthcheck.sh
curl -s http://127.0.0.1:11434/api/tags
curl -s -o /dev/null -w "%{http_code}\n" http://127.0.0.1:8080
```

Next options:

- Add RAG → [06](06-rag-personal-docs.md)  
- Harden → [07](07-security-networking.md)  
- Upgrade to HAT → [04](04-ai-hat-plus-2-setup.md)  
