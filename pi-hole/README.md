# Pi Hole

Network-wide Ad Blocking

- **Documentation**: https://pi-hole.net/
- **Category**: `proxy`
- **Tags**: ad-block,dns,sinkhole,ntp,dhcp

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh pi-hole
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 pi-hole
   ```

2. **Start the service:**
   ```bash
   cd pi-hole
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `pihole` | `pihole/pihole:2026.11.0` | `${PIHOLE_DNS_BIND_ADDRESS:-127.0.0.1}:53:53/tcp, ${PIHOLE_DNS_BIND_ADDRESS:-127.0.0.1}:53:53/udp` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `PIHOLE_DNS_BIND_ADDRESS` | `127.0.0.1` | Default: `127.0.0.1`. |
| `TZ` | `Europe/London` | Default: `Europe/London`. |
| `SERVICE_PASSWORD_PIHOLE` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `FTLCONF_dns_listeningMode` | `all` | Default: `all`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
