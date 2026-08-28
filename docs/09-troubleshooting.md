# 09 — Troubleshooting

## Quick triage

```bash
./scripts/healthcheck.sh
free -h
df -h
vcgencmd measure_temp
docker ps -a
systemctl --failed
```

## Ollama (CPU)

| Symptom | Checks |
|---------|--------|
| `ollama: command not found` | Reinstall; ensure PATH / service installed |
| Model pull fails | Network/DNS; disk space |
| OOM / killed | Smaller model; reduce parallel; add zram carefully |
| Extremely slow | Cooler; NVMe; smaller model; close desktop apps |

```bash
systemctl status ollama --no-pager
journalctl -u ollama -n 100 --no-pager
curl -s http://127.0.0.1:11434/api/tags
```

## Open WebUI

| Symptom | Checks |
|---------|--------|
| Blank page / starting | `docker logs -f open-webui` (wait ~60s) |
| No models listed | `OLLAMA_BASE_URL` wrong; backend down |
| `exec format error` | Wrong arch image; use official ARM64 builds |
| Port conflict | Another service on 8080/3000 |

CPU example URL: `http://127.0.0.1:11434`  
HAT example URL: `http://127.0.0.1:8000`

## AI HAT+ 2 / Hailo

| Symptom | Checks |
|---------|--------|
| No `/dev/hailo0` | Reseat FPC; power; `dmesg \| grep -i hailo` |
| `hailortcli` fails | `hailo-h10-all` installed? reboot after install? |
| Package conflicts | Do not mix `hailo-all` (Hailo-8) with `hailo-h10-all` |
| GenAI deb fails | Version mismatch; purge conflicting pkgs; follow official docs |
| Empty model list | GenAI zoo installed? `hailo-ollama` running? |

```bash
ls -l /dev/hailo0
hailortcli fw-control identify
curl -s http://127.0.0.1:8000/hailo/v1/list
journalctl -u hailo-ollama -n 100 --no-pager
```

Official AI troubleshooting starting points:

- https://www.raspberrypi.com/documentation/computers/ai.html  
- Raspberry Pi forums + Hailo community  

## Thermals & power

| Symptom | Fix |
|---------|-----|
| Random freezes under load | 27W PSU; quality cable |
| Temp > ~80°C | Improve airflow; verify cooler |
| PCIe device flaky | Check FPC seating; power |

## RAG

| Symptom | Fix |
|---------|-----|
| Irrelevant answers | Smaller chunks; better embeddings; fewer top-k |
| Disk full | Prune corpora; move Chroma to SSD |
| Slow ingest | Batch fewer files; lighter embed model |

## Collect a debug bundle (sanitized)

```bash
mkdir -p /tmp/pi-ai-debug
uname -a > /tmp/pi-ai-debug/uname.txt
free -h > /tmp/pi-ai-debug/mem.txt
dpkg -l | grep -i hailo > /tmp/pi-ai-debug/hailo-pkgs.txt || true
docker ps > /tmp/pi-ai-debug/docker.txt || true
# Redact IPs/hostnames before sharing
```
