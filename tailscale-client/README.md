# Tailscale Client

Tailscale securely connects your devices over the internet using WireGuard.

- **Documentation**: https://tailscale.com/kb
- **Category**: `networking`
- **Tags**: vpn, wireguard, remote-access

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh tailscale-client
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 tailscale-client
   ```

2. **Start the service:**
   ```bash
   cd tailscale-client
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `tailscale-client` | `tailscale/tailscale:v1.104.7` | `-` |
| `nginx` | `nginx:1.31.8` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TS_HOSTNAME` | `coolify-ts` | Default: `coolify-ts`. |
| `TS_AUTHKEY` | ``(empty)`` | Required configuration value (set before starting). |
| `TS_STATE_DIR` | `/var/lib/tailscale` | Default: `/var/lib/tailscale`. |
| `TS_USERSPACE` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
