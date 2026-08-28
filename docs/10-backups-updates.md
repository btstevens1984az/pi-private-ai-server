# 10 — Backups & updates

## What to back up

| Asset | Location (typical) | Priority |
|-------|--------------------|----------|
| Open WebUI data | Docker volume `open-webui` | High |
| Ollama models | `~/.ollama` | Medium (re-pullable) |
| Hailo GenAI models | Package-managed paths | Medium |
| RAG corpus | Your docs folder + Chroma | **Critical** |
| Compose/env | `docker/.env` | High (no secrets in git) |
| systemd units | `/etc/systemd/system/hailo-ollama.service` | Medium |

## Backup script

```bash
./scripts/backup.sh ~/backups/pi-ai
```

The script archives Docker volumes and config examples. Store the tarball on another disk or encrypted drive.

### Manual Open WebUI volume backup

```bash
docker run --rm \
  -v open-webui:/data \
  -v "$HOME/backups:/backup" \
  alpine tar czf /backup/open-webui-$(date +%F).tar.gz -C /data .
```

## Restore sketch

1. Reinstall OS + Docker + backends  
2. Restore volume tarball into a fresh `open-webui` volume  
3. Re-pull models if needed  
4. Restore RAG corpus and re-index if vector DB not restored  

## Updates

```bash
./scripts/update-stack.sh
```

Typical cadence (home lab):

| Component | Cadence |
|-----------|---------|
| `apt` OS packages | Weekly |
| EEPROM | When prompted / monthly |
| Open WebUI image | Monthly or when needed |
| Ollama | Monthly |
| Hailo GenAI deb | When Raspberry Pi/Hailo publish fixes — read changelogs |

### Update caution (Hailo)

Hailo package upgrades can conflict. Snapshot with `backup.sh` before major GenAI upgrades. Prefer documented version sets that match official Pi AI docs.

## After update smoke test

```bash
./scripts/healthcheck.sh
# send one chat in Open WebUI
# run one RAG query if used
```
