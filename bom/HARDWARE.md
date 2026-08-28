# Bill of Materials — Pi Private AI Server

Approximate **USD** street prices as of **2026**. Prices vary by region and stock.
Prefer official Raspberry Pi Authorized Resellers when possible.

## Tier summary

| Tier | Target | Approx. total |
|------|--------|---------------|
| A — Budget CPU | Learn local LLMs | **$110–160** |
| B — Recommended CPU | Daily private chat + RAG | **$180–260** |
| C — Flagship Accelerated | AI HAT+ 2 GenAI | **$280–420** |

---

## Core compute (all tiers)

| Item | Qty | Approx. | Notes / links |
|------|-----|---------|---------------|
| [Raspberry Pi 5 (8 GB)](https://www.raspberrypi.com/products/raspberry-pi-5/) | 1 | $80 | **Minimum** for comfortable 1–1.5B models |
| Raspberry Pi 5 (16 GB) | 1 | higher | **Preferred** when available (more headroom for UI + RAG) |
| [Raspberry Pi 27W USB-C PSU](https://www.raspberrypi.com/products/27w-power-supply/) | 1 | $12 | Required for PCIe peripherals / stability |
| microSD (A2, 64 GB+) *or* NVMe boot | 1 | $10–25 | Prefer NVMe for model load times |
| Case (open / aluminum / rack) | 1 | $10–40 | Ensure clearance for HAT + cooler |

---

## Cooling (strongly recommended)

| Item | Approx. | Notes |
|------|---------|-------|
| [Raspberry Pi Active Cooler](https://www.raspberrypi.com/products/active-cooler/) | $5–10 | **Mandatory** for sustained CPU inference |
| Aftermarket low-profile cooler | $10–25 | Verify HAT clearance |

CPU Ollama will peg all cores; without cooling you will throttle hard.

---

## Storage options

| Item | Approx. | Notes |
|------|---------|-------|
| microSD A2 64–128 GB | $10–25 | OK for learning; slow model loads |
| NVMe SSD 256–512 GB | $25–60 | **Recommended** |
| [M.2 HAT+](https://www.raspberrypi.com/products/m2-hat-plus/) or compatible NVMe adapter | $12–25 | Check coexistence with AI HAT+ 2 (PCIe mux / dual HAT solutions) |

> **PCIe note:** Pi 5 has one PCIe interface. AI HAT+ 2 uses PCIe. For NVMe *and* AI HAT+ 2 together, use a vendor-supported dual-HAT / PCIe switch solution or boot from microSD and keep models on USB SSD. Document your chosen topology in your own notes.

---

## Flagship accelerator

| Item | Approx. | Notes / links |
|------|---------|---------------|
| [Raspberry Pi AI HAT+ 2](https://www.raspberrypi.com/products/ai-hat-plus-2/) | $130–200 | Hailo-10H, **40 TOPS INT4**, **8 GB** onboard RAM |
| Included / optional heatsink | — | Fit heatsink per official assembly guide |

### AI HAT family comparison

| Product | Chip | GenAI LLMs | Dedicated RAM | Typical use |
|---------|------|------------|---------------|-------------|
| AI HAT+ (13/26 TOPS) | Hailo-8L / Hailo-8 | No (vision focus) | Shared | Camera / CV |
| **AI HAT+ 2** | **Hailo-10H** | **Yes** | **8 GB** | **Local LLMs / VLMs** |

---

## Networking & remote access (optional)

| Item | Approx. | Notes |
|------|---------|-------|
| Gigabit Ethernet (built-in) | $0 | Preferred for model pulls |
| USB Gigabit adapter | $15 | Rarely needed on Pi 5 |
| Tailscale / WireGuard (software) | $0 | Best remote access pattern |

---

## Air-gap / field kit (optional)

| Item | Approx. | Notes |
|------|---------|-------|
| USB SSD preloaded with models | $40–80 | Stage models before disconnecting WAN |
| USB-C PD battery bank (27W+ capable) | $40–100 | Verify sustained 5V high-current delivery |
| Compact rugged case | $20–60 | Cable strain relief matters |

---

## Example carts

### Tier A — Budget CPU (~$130)

1. Pi 5 8 GB  
2. Active Cooler  
3. 27W PSU  
4. 64 GB A2 microSD  
5. Simple case  

### Tier B — Recommended CPU (~$220)

1. Tier A  
2. M.2 HAT+ + 256 GB NVMe  
3. Better case with airflow  

### Tier C — Flagship (~$350)

1. Pi 5 8 GB or 16 GB  
2. Active Cooler  
3. 27W PSU  
4. AI HAT+ 2  
5. Fast storage (NVMe *or* USB SSD if PCIe is used by the HAT)  
6. Case with HAT clearance  

---

## Alternatives

| Instead of… | Consider… | Trade-off |
|-------------|-----------|-----------|
| AI HAT+ 2 | CPU-only Ollama | Cheaper; hotter; slower sustained GenAI |
| Official Active Cooler | Quality third-party cooler | Verify fit under HAT |
| Open WebUI | CLI-only Ollama / API clients | Less friendly UX |
| Raspberry Pi OS Lite | Desktop image | Easier GUI; more RAM used |
| Hailo GenAI models | GGUF via Ollama CPU | Broader model choice; no HAT accel |

---

## Consumables / time budget

| Task | Typical time |
|------|--------------|
| Flash OS + first boot | 20–40 min |
| CPU Ollama + Open WebUI | 30–60 min |
| AI HAT+ 2 hardware + Hailo stack | 60–180 min |
| First model pulls | 10–60 min (network dependent) |
| RAG corpus ingest | Varies by document size |

---

## Official product links

- Pi 5: https://www.raspberrypi.com/products/raspberry-pi-5/  
- AI HAT+ 2: https://www.raspberrypi.com/products/ai-hat-plus-2/  
- Active Cooler: https://www.raspberrypi.com/products/active-cooler/  
- 27W PSU: https://www.raspberrypi.com/products/27w-power-supply/  
- M.2 HAT+: https://www.raspberrypi.com/products/m2-hat-plus/  

Return to the [README](../README.md).
