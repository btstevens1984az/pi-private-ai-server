# 02 — Base OS setup

## Recommended image

**Raspberry Pi OS (64-bit) Lite** — Bookworm or **Trixie** (follow whatever the current Raspberry Pi AI docs require for Hailo packages).

Why Lite?

- More free RAM for models and Open WebUI  
- Smaller attack surface  
- Ideal for headless private servers  

Desktop is fine if you prefer a local browser on the Pi.

## Flash with Raspberry Pi Imager

1. Install [Raspberry Pi Imager](https://www.raspberrypi.com/software/)  
2. Choose **Raspberry Pi 5** → **Raspberry Pi OS (other)** → **Lite (64-bit)** (or Desktop)  
3. In OS customization:  
   - Set hostname (e.g. `pi-ai`)  
   - Enable SSH  
   - Set username/password  
   - Configure Wi‑Fi **or** plan to use Ethernet  
4. Write the image, insert media, power on  

## First login & updates

```bash
sudo apt update
sudo apt full-upgrade -y
sudo rpi-eeprom-update -a
sudo reboot
```

## Optional: boot from NVMe

If using an M.2 HAT+ (CPU path without AI HAT+ 2 on the same PCIe link):

1. Update EEPROM  
2. Follow Raspberry Pi NVMe boot documentation  
3. Clone or re-image onto the SSD  

## System hygiene for AI workloads

```bash
# Confirm architecture
uname -m   # expect aarch64

# Confirm memory
free -h

# Confirm thermals under idle
vcgencmd measure_temp
```

### Swap / zram (optional)

On 8 GB boards running UI + model + RAG, compressed swap (zram) can prevent hard OOM kills. Prefer reducing concurrent services over relying on disk swap.

## Firewall placeholder

Do not expose services yet. After Open WebUI is up, harden with [07 — Security & networking](07-security-networking.md).

## Helper script

From this repository on the Pi:

```bash
git clone https://github.com/btstevens1984az/pi-private-ai-server.git
cd pi-private-ai-server
chmod +x scripts/*.sh
./scripts/bootstrap-pi.sh
```

Next:

- CPU path → [03 — Ollama + Open WebUI](03-cpu-ollama-openwebui.md)  
- Flagship → [04 — AI HAT+ 2 setup](04-ai-hat-plus-2-setup.md)  
