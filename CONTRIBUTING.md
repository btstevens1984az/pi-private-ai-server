# Contributing

Thanks for helping improve **Pi Private AI Server** — a practical guide and
toolkit for running private local LLMs on Raspberry Pi 5.

## Ways to contribute

- Fix typos, broken links, or outdated package versions
- Improve hardware BOM prices, alternatives, and regional availability
- Add tested scripts, Compose variants, or RAG recipes
- Share measured performance numbers (model, tokens/sec, RAM, cooling)
- Improve accessibility and beginner clarity in docs

## Before you start

1. Prefer linking to **official upstream docs** (Raspberry Pi, Hailo, Ollama,
   Open WebUI) when versions change frequently.
2. Do **not** commit model weights, personal documents, API keys, or `.env` files.
3. Keep scripts POSIX/`bash`-friendly for Raspberry Pi OS (arm64).
4. Note the OS release you tested (e.g. Raspberry Pi OS Trixie 64-bit Lite).

## Development workflow

```bash
git clone https://github.com/btstevens1984az/pi-private-ai-server.git
cd pi-private-ai-server
# edit docs/scripts/configs
# test on a Pi 5 when possible
```

### Pull requests

- Use a clear branch name: `docs/rag-chroma`, `fix/healthcheck-script`
- Describe what you changed and why
- Include hardware + software versions if the change is runtime-related
- Keep PRs focused; split large changes when possible

### Commit style

Prefer short, imperative messages:

- `docs: clarify Hailo GenAI package install`
- `scripts: add NVMe model path check to healthcheck`
- `docker: pin Open WebUI host networking example`

## Documentation conventions

- Prefer copy-pasteable commands
- Call out **CPU path** vs **AI HAT+ 2 path** explicitly
- Mark approximate prices as approximate and date them
- Warn about air-gap / privacy implications honestly

## Code of conduct

By participating, you agree to uphold our [Code of Conduct](CODE_OF_CONDUCT.md).

## Questions

Open a GitHub Discussion or Issue. For security-sensitive reports, see
[SECURITY.md](SECURITY.md).
