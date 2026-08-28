# Recommended models — Pi Private AI Server

Stay small. Prefer **1B–1.5B** (sometimes ~3B on 16 GB / HAT).

## CPU (Ollama GGUF)

| Model | Pull | Best for |
|-------|------|----------|
| Llama 3.2 1B | `ollama pull llama3.2:1b` | Fast general chat |
| Qwen2.5 1.5B | `ollama pull qwen2.5:1.5b` | Everyday assistant |
| Qwen2.5-Coder 1.5B | `ollama pull qwen2.5-coder:1.5b` | Private coding help |
| DeepSeek-R1-Distill Qwen 1.5B | `ollama pull deepseek-r1:1.5b` | Reasoning-style tasks (tag may vary) |
| Gemma 2/3 1–2B class | check ollama.com library | Lightweight chat |

Helper:

```bash
./scripts/pull-models.sh cpu
```

## Flagship (Hailo GenAI / hailo-ollama)

Exact tags come from:

```bash
curl --silent http://localhost:8000/hailo/v1/list
```

Common examples in the 2026 Hailo/Pi ecosystem:

| Model (example tag) | Best for |
|---------------------|----------|
| `llama3.2:1b` | Chat / summarization |
| `qwen2.5-instruct:1.5b` | General instruct |
| `qwen2.5-coder:1.5b` | Coding |
| `deepseek_r1:1.5b` / distill variants | Reasoning |
| `qwen2:1.5b` | Base / older zoo entries |

```bash
./scripts/pull-models.sh hat
```

## Selection tips

1. Prefer models you will **actually use daily** over larger showcase models  
2. One loaded model at a time on 8 GB hosts  
3. HEF (Hailo) and GGUF (Ollama) are **not** interchangeable  
4. Custom LLM compile to HEF is generally unavailable; use zoo models (+ LoRA where Hailo documents it)  

## Storage planning

| Content | Rough size |
|---------|------------|
| Each 1–1.5B quantized model | ~1–2+ GB |
| Open WebUI image | ~2–3 GB |
| RAG corpus | Highly variable |

Put models on SSD when possible.
