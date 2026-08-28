# 08 — Performance & models

## Expectations

A Pi Private AI Server is for **privacy, learning, and edge utility** — not GPT-4-class quality or speed.

| Workload | Guidance |
|----------|----------|
| Interactive chat 1B–1.5B | Good target |
| Coding help (Qwen2.5-Coder 1.5B) | Practical for small tasks |
| Long RAG contexts | Watch RAM; retrieve fewer chunks |
| 7B+ on CPU | Usually too slow / heavy on 8 GB |

## CPU path knobs

- Quantization (Q4_K_M etc.) via Ollama tags  
- `OLLAMA_MAX_LOADED_MODELS=1`  
- `OLLAMA_NUM_PARALLEL=1`  
- NVMe/USB SSD for model load time  
- Active cooler to avoid thermal throttle  

Measure:

```bash
vcgencmd measure_temp
# time a prompt with /api/generate and record tokens/sec in your notes
```

## HAT path knobs

- Use HEF models from the Hailo GenAI zoo only  
- Keep host CPU free for UI / RAG / Docker  
- Ensure HAT heatsink + case airflow  
- Confirm device with `hailortcli fw-control identify`  

## Model matrix

See [`../models/RECOMMENDED.md`](../models/RECOMMENDED.md).

## Rough qualitative table

| Setup | Feel |
|-------|------|
| CPU 1B Q4 | Snappy enough for short answers |
| CPU 1.5B Q4 | Usable; patience on long outputs |
| CPU 3B | Hit-or-miss on 8 GB |
| HAT 1–1.5B | Better sustained; CPU freer |

Community: open a PR with your measured tokens/sec, model name, OS version, and cooling.

## Bottlenecks checklist

1. Thermals (`measure_temp` climbing → throttle)  
2. SD card I/O (move models off microSD)  
3. Too many Docker services  
4. Multiple models loaded  
5. Huge RAG context windows  
