# 01 — Hardware & BOM

This guide selects hardware for a **Pi Private AI Server**.

Full tables and links: [`../bom/HARDWARE.md`](../bom/HARDWARE.md).

## Decision tree

```text
Need accelerated GenAI / less CPU load?
 ├─ Yes → Flagship: Pi 5 + AI HAT+ 2 (+ cooling + power + storage)
 └─ No  → CPU path: Pi 5 8GB+ + Active Cooler (+ NVMe strongly recommended)
```

## Non-negotiables

1. **Raspberry Pi 5** (not Pi 4 for this guide’s expectations)
2. **8 GB RAM minimum** (16 GB preferred)
3. **Active cooling**
4. **Official 27W PSU** (or equivalent quality PD supply)
5. **Fast storage** for multi‑GB models (NVMe or good USB SSD)

## AI HAT+ 2 specifics

- Hailo-10H NPU  
- Up to **40 TOPS (INT4)** for GenAI workloads  
- **8 GB dedicated onboard RAM** for models  
- PCIe attachment on Pi 5  
- Production longevity stated by Raspberry Pi through at least **January 2036**

Assembly: follow the official accessory guide before installing software:

https://www.raspberrypi.com/documentation/accessories/ai-hat-plus.html

## PCIe / storage coexistence

Pi 5 exposes a single PCIe link to HATs/kits. If AI HAT+ 2 occupies PCIe:

- Boot from microSD and store models on USB SSD, **or**
- Use a supported dual-adapter / switch solution from a reputable vendor

Plan this **before** buying cases and cables.

## Shopping checklist

- [ ] Pi 5 8 GB or 16 GB  
- [ ] 27W USB-C PSU  
- [ ] Active Cooler  
- [ ] Storage plan (SD / NVMe / USB SSD)  
- [ ] Case with airflow and HAT clearance  
- [ ] (Flagship) AI HAT+ 2  
- [ ] Ethernet cable for first-time model downloads  

Next: [02 — Base OS setup](02-base-os-setup.md).
