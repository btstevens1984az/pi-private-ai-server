# 07 — Security, networking & remote access

Local does not automatically mean secure. Harden deliberately.

## Threat model (home / lab)

| Threat | Mitigation |
|--------|------------|
| Random internet scanners | No public port-forwards for AI APIs |
| Curious LAN users | Open WebUI auth + separate VLAN optional |
| Lost SD/SSD | Disk encryption / encrypted backups |
| Supply-chain models | Pull from trusted registries only |
| Prompt/data exfil via plugins | Disable untrusted tools; air-gap when needed |

## Default posture

1. Bind services to **localhost** or LAN only  
2. Enable **Open WebUI authentication**  
3. Prefer **Tailscale / WireGuard** for remote access  
4. Keep OS packages updated  

## Firewall (nftables/ufw example)

Example with `ufw` (adjust interface/IPs):

```bash
sudo apt install ufw -y
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow OpenSSH
# UI only from LAN example — replace subnet
sudo ufw allow from 192.168.1.0/24 to any port 8080
sudo ufw enable
sudo ufw status
```

Do **not** publish `11434` or `8000` unless you fully trust the client network.

## Open WebUI auth

- Create a strong admin password on first signup  
- Disable open signup after your accounts exist (admin settings)  
- Use HTTPS via reverse proxy (Caddy/Nginx) + Tailscale if leaving home network  

## Air-gapped operation

<p align="center">See <code>images/airgapped-field-use.png</code> for the concept.</p>

1. On a networked Pi: install packages, pull models, update OS  
2. Optional: copy model directories to offline media  
3. Disconnect WAN / disable Wi‑Fi  
4. Verify chat + RAG still function  

## Remote access patterns

| Pattern | Recommendation |
|---------|----------------|
| Tailscale to Pi | **Best default** |
| WireGuard home VPN | Excellent |
| Cloudflare Tunnel | Possible; review trust model |
| Raw port-forward | **Avoid** for Ollama/Open WebUI |

## SSH hardening (baseline)

```bash
# /etc/ssh/sshd_config.d/hardening.conf (illustrative)
PasswordAuthentication no   # after installing your SSH key
PermitRootLogin no
```

## Backups & secrets

- Never commit `.env`  
- Treat Docker volumes and `~/.ollama` as sensitive  
- See [10 — Backups & updates](10-backups-updates.md)  

## Incident basics

If you accidentally exposed a port:

1. Close the firewall / cloud forward  
2. Rotate Open WebUI passwords  
3. Review chat history for sensitive prompts  
4. Re-pull models only from trusted sources if integrity is uncertain  
