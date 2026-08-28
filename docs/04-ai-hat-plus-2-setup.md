# 04 — Flagship: AI HAT+ 2 + Hailo GenAI

This path uses the **Raspberry Pi AI HAT+ 2** (Hailo-10H) for accelerated generative AI.

> Official source of truth (follow when versions change):  
> https://www.raspberrypi.com/documentation/computers/ai.html#LLMs  
> https://www.raspberrypi.com/documentation/accessories/ai-hat-plus.html

Community packages and Hailo Developer Zone builds evolve quickly (5.1.x → 5.2.x → 5.3.x). Prefer the **current official Raspberry Pi documentation** if anything here disagrees.

## What you get

| Piece | Role |
|-------|------|
| Pi 5 | Host OS, Docker, Open WebUI |
| AI HAT+ 2 / Hailo-10H | NPU inference + **8 GB** dedicated AI RAM |
| `hailo-h10-all` (apt) | Drivers / runtime for Hailo-10 |
| Hailo GenAI Model Zoo deb | `hailo-ollama` + curated HEF LLMs |
| Open WebUI | Chat frontend → `http://127.0.0.1:8000` |

## Hardware assembly

1. Power off and unplug the Pi  
2. Mount the AI HAT+ 2 with the official PCIe FPC and spacers  
3. Fit the HAT heatsink  
4. Ensure Active Cooler clearance / airflow  
5. Use a **27W** PSU  

Details: Raspberry Pi AI HAT+ hardware assembly docs.

## Software prerequisites (Hailo-10)

Update OS and EEPROM first ([02 — Base OS](02-base-os-setup.md)).

```bash
sudo apt update
sudo apt full-upgrade -y
sudo rpi-eeprom-update -a
sudo reboot
```

Install Hailo-10 dependencies (**not** `hailo-all` — that is for older Hailo-8 products):

```bash
sudo apt install dkms
sudo apt install hailo-h10-all
sudo reboot
```

Verify:

```bash
hailortcli fw-control identify
# Expect Hailo-10 / HAILO10H style identification

ls -l /dev/hailo0
dmesg | grep -i hailo | tail -n 30
```

## Install Hailo Ollama / GenAI Model Zoo

Official docs currently document installing the Hailo GenAI Model Zoo Debian package (example version **5.1.1** — check for newer):

```bash
# Example — verify the URL/version on the official AI docs or Hailo downloads page
wget https://dev-public.hailo.ai/2025_12/Hailo10/hailo_gen_ai_model_zoo_5.1.1_arm64.deb
sudo dpkg -i hailo_gen_ai_model_zoo_5.1.1_arm64.deb
```

If `dpkg` reports conflicts with older Hailo packages, purge conflicting packages carefully, then reinstall — see [09 — Troubleshooting](09-troubleshooting.md) and Raspberry Pi forums for current conflict resolution.

## Start hailo-ollama

```bash
hailo-ollama
```

In another session:

```bash
curl --silent http://localhost:8000/hailo/v1/list
```

### Pull models

Model names depend on the GenAI package version. Examples seen in the ecosystem:

```bash
curl --silent http://localhost:8000/api/pull \
  -H 'Content-Type: application/json' \
  -d '{ "model": "llama3.2:1b", "stream": true }'

curl --silent http://localhost:8000/api/pull \
  -H 'Content-Type: application/json' \
  -d '{ "model": "qwen2.5-coder:1.5b", "stream": true }'

curl --silent http://localhost:8000/api/pull \
  -H 'Content-Type: application/json' \
  -d '{ "model": "qwen2.5-instruct:1.5b", "stream": true }'

curl --silent http://localhost:8000/api/pull \
  -H 'Content-Type: application/json' \
  -d '{ "model": "deepseek_r1:1.5b", "stream": true }'
```

Use exact names from `/hailo/v1/list`.

### Test chat API

```bash
curl --silent http://localhost:8000/api/chat \
  -H 'Content-Type: application/json' \
  -d '{"model": "qwen2.5-coder:1.5b", "messages": [{"role": "user", "content": "Write a Python hello world."}]}'
```

## Persist hailo-ollama with systemd

```bash
sudo tee /etc/systemd/system/hailo-ollama.service >/dev/null <<'EOF'
[Unit]
Description=Hailo Ollama (AI HAT+ 2)
After=network.target

[Service]
Type=simple
# Newer packages may honor OLLAMA_HOST; older ones may use JSON config.
# Environment=OLLAMA_HOST=127.0.0.1:8000
ExecStart=/usr/bin/hailo-ollama
Restart=on-failure
RestartSec=3

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable --now hailo-ollama
sudo systemctl status hailo-ollama --no-pager
```

Bind to LAN only when you understand the risk ([07](07-security-networking.md)).

## Open WebUI → Hailo backend

Install Docker ([03](03-cpu-ollama-openwebui.md) or official Debian Docker Engine steps in the Pi AI docs).

```bash
docker pull ghcr.io/open-webui/open-webui:main

docker run -d \
  --name open-webui \
  --network=host \
  -v open-webui:/app/backend/data \
  -e OLLAMA_BASE_URL=http://127.0.0.1:8000 \
  --restart always \
  ghcr.io/open-webui/open-webui:main
```

Compose: `docker/docker-compose.hat.yml`

Open `http://<pi-ip>:8080`.

## Important limitations (honest)

- Curated HEF models only — **arbitrary GGUF ≠ automatic HAT acceleration**  
- Custom LLM compile to HEF is generally **not** available; **LoRA** may be supported in Hailo tooling for supported bases  
- `hailo-ollama` focuses on LLM chat/generate APIs; embeddings/RAG usually stay on CPU  
- Software maturity is evolving; pin versions that work for you and document them  

## After reboot checklist

```bash
sudo systemctl start docker
docker start open-webui
sudo systemctl start hailo-ollama   # if enabled
./scripts/healthcheck.sh
```

Next: [05 — Docker](05-docker-deployment.md) · [06 — RAG](06-rag-personal-docs.md) · [08 — Performance](08-performance-models.md)
