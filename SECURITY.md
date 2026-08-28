# Security Policy

## Privacy-first design goals

This project helps you run inference **on your own hardware**. That reduces
cloud exposure, but it does **not** automatically make a deployment secure.

You are responsible for:

- Binding services to trusted networks only (prefer LAN / Tailscale / VPN)
- Enabling authentication on Open WebUI in shared environments
- Keeping Raspberry Pi OS, Docker, Hailo packages, and models updated
- Not exposing ports `11434`, `8000`, or `8080` to the public internet
- Treating uploaded RAG documents as sensitive data

## Supported versions

Documentation and scripts track current Raspberry Pi OS (64-bit) and current
Hailo / Ollama / Open WebUI guidance. Older releases may still work but are
best-effort.

## Reporting a vulnerability

If you discover a security issue in **this repository's scripts or configs**:

1. Prefer a **private** GitHub Security Advisory on the repository, or
2. Open a minimal public issue **without** exploit details if private reporting
   is unavailable.

Please include:

- Affected file(s) and versions
- Reproduction steps on Raspberry Pi OS (arm64)
- Impact assessment (local privilege, remote exposure, data leak)

We aim to acknowledge reports within a few days.

## Hardening checklist

See [docs/07-security-networking.md](docs/07-security-networking.md) for the
full guide. Minimum baseline:

- [ ] Firewall allows only SSH + UI ports from trusted hosts
- [ ] Open WebUI auth enabled; strong admin password
- [ ] Ollama / hailo-ollama not reachable from the public internet
- [ ] Unattended upgrades or a regular update schedule
- [ ] Encrypted backups for RAG corpora and chat history
