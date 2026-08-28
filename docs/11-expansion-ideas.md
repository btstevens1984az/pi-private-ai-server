# 11 — Expansion ideas

Once the private chat server is stable, extend carefully — one subsystem at a time.

## Voice interface

- Local STT (Whisper.cpp small models) + TTS  
- Push-to-talk on LAN only  
- Keep mics out of cloud APIs if privacy is the goal  

## Home Assistant

- Call Ollama/`hailo-ollama` HTTP APIs from automations  
- Summarize sensor logs locally  
- Never expose the AI API to the internet for HA  

## Multi-model serving

- CPU Ollama for embeddings + general GGUF experiments  
- Hailo path for interactive chat HEFs  
- Route in Open WebUI by model name  

## Coding workstation companion

- Point Continue / local IDE plugins at `http://pi:11434` or Hailo port  
- Use Qwen2.5-Coder 1.5B for small refactors  
- Keep repositories on trusted disks  

## Vision / VLM experiments

AI HAT+ 2 also targets VLMs and vision pipelines via Hailo apps. Start from:

- https://github.com/hailo-ai/hailo-apps  
- Raspberry Pi camera + Hailo demos in official AI docs  

## Fleet / classroom

- Image a golden microSD/NVMe  
- Document pinned package versions  
- Separate student VLANs from admin  

## Observability

- `healthcheck.sh` via cron + email/ntfy on failure  
- Simple node exporter + Grafana on another host  

## What not to chase early

- 70B models on Pi  
- Public reverse proxies without auth  
- Unpinned `:latest` everything in production  

Return to the [README](../README.md).
