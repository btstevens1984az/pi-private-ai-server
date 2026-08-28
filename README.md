# Pi Private AI Server

**Turn a Raspberry Pi 5 into a fully offline, privacy-focused local LLM server.**

Private coding assistant · RAG over your documents · Local chatbot · Air-gapped inference

[![License: MIT](https://img.shields.io/badge/License-MIT-0ea5e9.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Raspberry%20Pi%205-c51a4a.svg)](https://www.raspberrypi.com/products/raspberry-pi-5/)
[![AI HAT+ 2](https://img.shields.io/badge/Accel-AI%20HAT%2B%202%20Hailo--10H-22c55e.svg)](https://www.raspberrypi.com/products/ai-hat-plus-2/)
[![Stack](https://img.shields.io/badge/Stack-Ollama%20%7C%20Open%20WebUI%20%7C%20Docker-64748b.svg)](#-two-paths-one-goal)
[![Privacy](https://img.shields.io/badge/Privacy-Air--gapped%20ready-a855f7.svg)](#-privacy--security)

<p align="center">
  <img src="images/hero-pi5-ai-hat2.png" alt="Raspberry Pi 5 with AI HAT+ 2 hero shot" width="920" />
</p>

<p align="center"><em>Flagship build: Raspberry Pi 5 + official AI HAT+ 2 (Hailo-10H, 40 TOPS INT4, 8 GB dedicated AI RAM).</em></p>

---

## Why this exists

Cloud chatbots are convenient — and they see your prompts, code, and documents.
This repository is a complete, production-quality guide to building a **Private AI Server** on Raspberry Pi 5 that keeps inference **on your desk** (or fully air-gapped).

You get two practical paths:

| Path | Best for | Stack |
|------|----------|--------|
| **Quick Start (CPU)** | Budget builds, learning, small models | Ollama + Open WebUI |
| **Flagship (AI HAT+ 2)** | Sustained private GenAI without crushing the CPU | Hailo-10H + `hailo-ollama` + Open WebUI |

<p align="center">
  <img src="images/hardware-tiers.png" alt="CPU path vs AI HAT+ 2 flagship path" width="860" />
</p>

---

## Table of contents

- [Features](#-features)
- [Hardware tiers & cost](#-hardware-tiers--cost)
- [Architecture](#-architecture)
- [Quick Start (CPU)](#-quick-start-cpu)
- [Flagship path (AI HAT+ 2)](#-flagship-path-ai-hat-2)
- [Recommended models](#-recommended-models)
- [RAG over personal documents](#-rag-over-personal-documents)
- [Privacy & security](#-privacy--security)
- [Repository map](#-repository-map)
- [Documentation index](#-documentation-index)
- [Performance expectations](#-performance-expectations)
- [Troubleshooting](#-troubleshooting)
- [Credits & upstream](#-credits--upstream)
- [License](#-license)

---

## ✨ Features

- **Fully local inference** — prompts and documents stay on your network
- **Dual stack** — CPU Ollama *or* Hailo-accelerated `hailo-ollama`
- **ChatGPT-style UI** — Open WebUI in Docker
- **Private coding assistant** — Qwen2.5-Coder and similar small models
- **RAG-ready** — ingest personal PDFs/notes with local embeddings
- **Air-gap friendly** — download once, run offline forever
- **Ops scripts** — bootstrap, model pull, healthcheck, backup, update
- **Honest guidance** — model sizes, thermals, NVMe, and security callouts

<p align="center">
  <img src="images/open-webui-chat.png" alt="Local Open WebUI chat interface" width="860" />
</p>

---

## 🧰 Hardware tiers & cost

Approximate USD street prices (2026). See the full BOM in [`bom/HARDWARE.md`](bom/HARDWARE.md).

| Tier | Build | Est. cost | Time to first chat |
|------|-------|-----------|--------------------|
| **Budget CPU** | Pi 5 8 GB + cooler + microSD + 27W PSU | ~$110–160 | ~45–90 min |
| **Recommended CPU** | Above + NVMe SSD (M.2 HAT+) | ~$180–260 | ~1–2 hr |
| **Flagship Accelerated** | Pi 5 8/16 GB + Active Cooler + AI HAT+ 2 + NVMe (via suitable case/HAT combo) + 27W+ PSU | ~$280–420 | ~2–4 hr |

**Minimum:** Raspberry Pi 5 **8 GB**. **Preferred:** **16 GB** when available, active cooling, NVMe storage.

<p align="center">
  <img src="images/desk-assembled-case.png" alt="Assembled desk deployment" width="860" />
</p>

---

## 🏗 Architecture

<p align="center">
  <img src="images/architecture-topology.png" alt="Private AI Server architecture diagram" width="860" />
</p>

```text
Browser ──► Open WebUI (:8080)
               │
               ├─ CPU path ──────► Ollama (:11434) ──► Pi CPU / RAM
               │
               └─ Flagship path ─► hailo-ollama (:8000) ──► Hailo-10H + 8 GB onboard RAM

Optional RAG: Documents ──► Embeddings (CPU) ──► Vector DB ──► retrieved context ──► LLM
```

More detail: [`docs/architecture.md`](docs/architecture.md).

---

## 🚀 Quick Start (CPU)

> Use this path if you do not have an AI HAT+ 2 yet. It works on any Pi 5 8 GB+ with active cooling.

### 1. Flash OS

- Flash **Raspberry Pi OS (64-bit) Lite** (Bookworm or Trixie) with [Raspberry Pi Imager](https://www.raspberrypi.com/software/)
- Enable SSH, set user/password, configure Wi‑Fi or Ethernet
- Boot, then update:

```bash
sudo apt update && sudo apt full-upgrade -y
sudo reboot
```

### 2. Install Ollama

```bash
curl -fsSL https://ollama.com/install.sh | sh
ollama --version
```

Pull a small starter model:

```bash
ollama pull llama3.2:1b
ollama run llama3.2:1b "Say hello from my private Pi server."
```

### 3. Install Docker + Open WebUI

```bash
curl -fsSL https://get.docker.com | sh
sudo usermod -aG docker $USER
newgrp docker

docker run -d \
  --name open-webui \
  --network=host \
  -v open-webui:/app/backend/data \
  -e OLLAMA_BASE_URL=http://127.0.0.1:11434 \
  --restart always \
  ghcr.io/open-webui/open-webui:main
```

Open: `http://<pi-ip>:8080` — create the first admin account.

**Compose alternative:** [`docker/docker-compose.cpu.yml`](docker/docker-compose.cpu.yml)

Full walkthrough: [`docs/03-cpu-ollama-openwebui.md`](docs/03-cpu-ollama-openwebui.md)

---

## 🏎 Flagship path (AI HAT+ 2)

<p align="center">
  <img src="images/night-led-aesthetic.png" alt="AI HAT+ 2 night LED aesthetic" width="860" />
</p>

The **Raspberry Pi AI HAT+ 2** adds a **Hailo-10H** accelerator (**40 TOPS INT4**) and **8 GB dedicated onboard RAM** for generative AI — so inference does not crush the Pi CPU.

### High-level steps

1. Assemble AI HAT+ 2 on Pi 5 (official ribbon + spacers). Follow [Raspberry Pi AI HAT+ docs](https://www.raspberrypi.com/documentation/accessories/ai-hat-plus.html).
2. Update OS / EEPROM, install Hailo-10 packages (`dkms` + `hailo-h10-all`), reboot, verify with `hailortcli fw-control identify`.
3. Install Hailo GenAI Model Zoo / `hailo-ollama` (see official [Run LLMs guide](https://www.raspberrypi.com/documentation/computers/ai.html#LLMs)).
4. Start server: `hailo-ollama`
5. List & pull models via `http://localhost:8000`
6. Point Open WebUI at `OLLAMA_BASE_URL=http://127.0.0.1:8000`

```bash
# After software prerequisites are installed (see docs/04):
hailo-ollama

# New terminal — list available GenAI models
curl --silent http://localhost:8000/hailo/v1/list

# Pull an example model (names vary by GenAI package version)
curl --silent http://localhost:8000/api/pull \
  -H 'Content-Type: application/json' \
  -d '{ "model": "qwen2.5-coder:1.5b", "stream": true }'
```

Compose example: [`docker/docker-compose.hat.yml`](docker/docker-compose.hat.yml)  
Full guide: [`docs/04-ai-hat-plus-2-setup.md`](docs/04-ai-hat-plus-2-setup.md)

<p align="center">
  <img src="images/model-loading-dashboard.png" alt="Model loading dashboard concept" width="860" />
</p>

---

## 🧠 Recommended models

| Model | Path | Use case |
|-------|------|----------|
| **Llama 3.2 1B** | CPU / HAT | Fast general chat |
| **Qwen2.5-Instruct 1.5B** | CPU / HAT | Everyday assistant |
| **Qwen2.5-Coder 1.5B** | CPU / HAT | Private coding help |
| **DeepSeek-R1-Distill 1.5B** | CPU / HAT | Reasoning / math-style tasks |
| **Gemma / Phi-class ≤2B** | CPU | Extra CPU-only options |

Stay in the **1B–1.5B (occasionally ~3B)** class on Pi 5. Larger models are usually too slow or RAM-hungry for interactive use.

Details & pull commands: [`models/RECOMMENDED.md`](models/RECOMMENDED.md)

---

## 📚 RAG over personal documents

<p align="center">
  <img src="images/rag-document-flow.png" alt="RAG document flow diagram" width="860" />
</p>

Keep embeddings and your vector store **local**:

1. Use Open WebUI knowledge / documents features pointed at your local backend, **or**
2. Run the optional pipeline in [`rag/`](rag/) (ingest → embeddings → Chroma → query)

Guide: [`docs/06-rag-personal-docs.md`](docs/06-rag-personal-docs.md)

---

## 🔒 Privacy & security

<p align="center">
  <img src="images/airgapped-field-use.png" alt="Air-gapped field deployment concept" width="860" />
</p>

| Do | Don't |
|----|--------|
| Keep UI on LAN, Tailscale, or VPN | Expose Ollama/`hailo-ollama` to the public internet |
| Enable Open WebUI authentication | Share an open admin account on untrusted networks |
| Download models on a trusted network, then go offline | Assume “local” means “hardened” |
| Encrypt backups of chats & RAG corpora | Commit `.env`, documents, or model weights to git |

Full guide: [`docs/07-security-networking.md`](docs/07-security-networking.md) · Policy: [`SECURITY.md`](SECURITY.md)

---

## 🗂 Repository map

```text
pi-private-ai-server/
├── README.md                 ← you are here
├── bom/HARDWARE.md           ← full bill of materials
├── configs/                  ← env & tuning examples
├── docker/                   ← Compose stacks (CPU / HAT / full)
├── docs/                     ← step-by-step guides
├── images/                   ← hero shots & diagrams
├── models/RECOMMENDED.md     ← model matrix
├── rag/                      ← optional RAG helpers
└── scripts/                  ← bootstrap, health, backup, update
```

---

## 📖 Documentation index

| # | Guide |
|---|--------|
| 01 | [Hardware & BOM](docs/01-hardware-and-bom.md) |
| 02 | [Base OS setup](docs/02-base-os-setup.md) |
| 03 | [CPU: Ollama + Open WebUI](docs/03-cpu-ollama-openwebui.md) |
| 04 | [AI HAT+ 2 + Hailo GenAI](docs/04-ai-hat-plus-2-setup.md) |
| 05 | [Docker deployment](docs/05-docker-deployment.md) |
| 06 | [RAG for personal docs](docs/06-rag-personal-docs.md) |
| 07 | [Security & networking](docs/07-security-networking.md) |
| 08 | [Performance & models](docs/08-performance-models.md) |
| 09 | [Troubleshooting](docs/09-troubleshooting.md) |
| 10 | [Backups & updates](docs/10-backups-updates.md) |
| 11 | [Expansion ideas](docs/11-expansion-ideas.md) |
| — | [Architecture](docs/architecture.md) |

Helper scripts: [`scripts/`](scripts/) — `bootstrap-pi.sh`, `install-ollama.sh`, `pull-models.sh`, `healthcheck.sh`, `backup.sh`, `update-stack.sh`

---

## ⏱ Performance expectations

Be realistic: this is **edge GenAI**, not a datacenter GPU.

| Setup | Typical interactive feel |
|-------|--------------------------|
| CPU 1B–1.5B Q4 | Usable chat; first token slower; keep cooler on |
| CPU 3B+ | Often sluggish on 8 GB |
| AI HAT+ 2 1–1.5B HEF | Much less CPU load; sustained private inference |

Measure your own tokens/sec and open a PR — community numbers welcome.

---

## 🛠 Troubleshooting

Common fixes (device not found, OOM, UI can't reach backend, thermal throttle) live in [`docs/09-troubleshooting.md`](docs/09-troubleshooting.md).

Quick checks:

```bash
./scripts/healthcheck.sh
free -h
vcgencmd measure_temp
docker ps
curl -s http://127.0.0.1:11434/api/tags    # CPU Ollama
curl -s http://127.0.0.1:8000/hailo/v1/list # Hailo path
```

---

## 🙏 Credits & upstream

This project packages community-friendly docs and scripts. Upstream projects own their trademarks and licenses:

- [Raspberry Pi AI HAT+ 2](https://www.raspberrypi.com/products/ai-hat-plus-2/) · [AI docs](https://www.raspberrypi.com/documentation/computers/ai.html) · [AI HAT+ accessory docs](https://www.raspberrypi.com/documentation/accessories/ai-hat-plus.html)
- [Hailo](https://hailo.ai/) · [hailo-apps](https://github.com/hailo-ai/hailo-apps) · GenAI model zoo packages
- [Ollama](https://ollama.com/)
- [Open WebUI](https://github.com/open-webui/open-webui)

Images in `/images` are project illustrations for documentation (see [`images/README.md`](images/README.md)).

---

## 📄 License

- **Code & scripts:** [MIT](LICENSE)
- **Documentation:** MIT (same LICENSE), unless otherwise noted
- Upstream models and packages remain under their respective licenses

---

<p align="center">
  <strong>Private AI, on your Pi.</strong><br />
  Built for learners, privacy enthusiasts, and edge-compute tinkerers.
</p>
