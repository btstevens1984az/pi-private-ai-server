# Architecture

## Goals

- Keep **prompts, documents, and embeddings on-prem**
- Offer a **simple CPU on-ramp** and a **flagship accelerated path**
- Prefer **composable services** (API + UI + optional RAG)

## Logical topology

```text
┌─────────────────────────────────────────────────────────────┐
│                     Trusted LAN / VPN                        │
│                                                             │
│   ┌──────────┐      ┌──────────────┐      ┌──────────────┐  │
│   │ Browser  │─────►│  Open WebUI  │─────►│ Inference    │  │
│   │ clients  │      │  (:8080)     │      │ backend      │  │
│   └──────────┘      └──────┬───────┘      └──────┬───────┘  │
│                            │                     │          │
│                            │              ┌──────┴───────┐  │
│                            │              │ CPU: Ollama  │  │
│                            │              │ :11434       │  │
│                            │              ├──────────────┤  │
│                            │              │ HAT: hailo-  │  │
│                            │              │ ollama :8000 │  │
│                            │              └──────┬───────┘  │
│                            │                     │          │
│                     ┌──────▼───────┐      ┌──────▼───────┐  │
│                     │ RAG store    │      │ Hailo-10H    │  │
│                     │ (optional)   │      │ + 8GB RAM    │  │
│                     └──────────────┘      └──────────────┘  │
└─────────────────────────────────────────────────────────────┘
```

See also: `images/architecture-topology.png`.

## Process responsibilities

| Component | Role | Notes |
|-----------|------|-------|
| Raspberry Pi 5 | Host OS, Docker, networking | 8 GB min |
| Ollama | CPU GGUF inference + API | Broad model zoo |
| hailo-ollama | Hailo GenAI API (Ollama-compatible subset) | Port 8000 typical |
| Open WebUI | Chat UX, users, optional docs | Docker on Trixie (Python 3.13 incompatibility) |
| Embeddings + vector DB | RAG | Usually CPU-side |

## Data flow — chat

1. User sends message in Open WebUI  
2. UI calls backend `/api/chat` (Ollama-compatible)  
3. Backend loads model (CPU RAM **or** HAT onboard RAM)  
4. Tokens stream back to UI  

## Data flow — RAG

1. Documents ingested and chunked  
2. Embedding model produces vectors (local)  
3. Chunks stored in Chroma / similar  
4. Query embeds → top-k retrieval → context injected into prompt  
5. LLM answers using retrieved context  

Diagram: `images/rag-document-flow.png`.

## Trust boundaries

| Zone | Contains | Exposure |
|------|----------|----------|
| Device | Models, chats, RAG corpus | Physical access |
| LAN | UI + APIs | Firewall / auth required |
| WAN | None by default | Do not port-forward APIs |

## Persistence

| Data | Typical location |
|------|------------------|
| Ollama models | `~/.ollama` |
| Hailo GenAI models | Managed by Hailo GenAI / hailo-ollama packages |
| Open WebUI | Docker volume `open-webui` |
| RAG | `rag/data`, Chroma volume, or Open WebUI knowledge store |

Back these up — see `docs/10-backups-updates.md`.
