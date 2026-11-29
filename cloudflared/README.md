# Cloudflared

Client for Cloudflare Tunnel, a daemon that exposes private services through the Cloudflare edge.

- **Documentation**: https://developers.cloudflare.com/cloudflare-one/connections/connect-networks/
- **Category**: `proxy`

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh cloudflared
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 cloudflared
   ```

2. **Start the service:**
   ```bash
   cd cloudflared
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `cloudflared` | `cloudflare/cloudflared:2026.11.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `CLOUDFLARE_TUNNEL_TOKEN` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
