# 05 — Docker deployment

Open WebUI on Raspberry Pi OS **Trixie** should run in Docker (Python 3.13 host incompatibility). Ollama may run on the host; Hailo `hailo-ollama` typically runs on the host with device access.

## Files in this repo

| File | Purpose |
|------|---------|
| `docker/docker-compose.cpu.yml` | Ollama container + Open WebUI |
| `docker/docker-compose.hat.yml` | Open WebUI → host `hailo-ollama` |
| `docker/docker-compose.full.yml` | UI + optional RAG helper profile |
| `docker/.env.example` | Ports and URLs |

## CPU stack

```bash
cd docker
cp .env.example .env
docker compose -f docker-compose.cpu.yml up -d
docker compose -f docker-compose.cpu.yml logs -f
```

Defaults:

- Ollama `11434`  
- Open WebUI published on `3000` → container `8080` (or host network variant)

## HAT stack

Ensure `hailo-ollama` listens on the host (port **8000** by default), then:

```bash
cd docker
cp .env.example .env
# set OLLAMA_BASE_URL=http://host.docker.internal:8000  (bridge)
# or use host networking as in the YAML comments
docker compose -f docker-compose.hat.yml up -d
```

## Host networking vs bridge

| Mode | Pros | Cons |
|------|------|------|
| `--network=host` | Simple localhost wiring | Shares host network namespace |
| Bridge + `host.docker.internal` | Clearer isolation | Extra env/`extra_hosts` |

Examples cover both patterns.

## Resource limits (8 GB Pi)

Keep UI light and avoid loading multiple models:

```yaml
# illustrative — adjust to your compose file
deploy:
  resources:
    limits:
      memory: 1G
```

For host Ollama, prefer env:

```text
OLLAMA_MAX_LOADED_MODELS=1
OLLAMA_NUM_PARALLEL=1
```

## Updates

```bash
./scripts/update-stack.sh
# or manually:
docker pull ghcr.io/open-webui/open-webui:main
docker compose -f docker/docker-compose.cpu.yml up -d
```

## Logs

```bash
docker logs -f open-webui
docker logs -f ollama   # if containerized
journalctl -u hailo-ollama -f
```
