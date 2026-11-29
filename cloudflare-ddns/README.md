# Cloudflare Ddns

A small, feature-rich, and robust Cloudflare DDNS updater.

- **Documentation**: https://github.com/favonia/cloudflare-ddns
- **Category**: `automation`
- **Tags**: cloud, ddns

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh cloudflare-ddns
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 cloudflare-ddns
   ```

2. **Start the service:**
   ```bash
   cd cloudflare-ddns
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `cloudflare-ddns` | `favonia/cloudflare-ddns:1.18.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `CLOUDFLARE_API_TOKEN` | ``(empty)`` | Required configuration value (set before starting). |
| `DOMAINS` | ``(empty)`` | Required configuration value (set before starting). |
| `PROXIED` | `false` | Default: `false`. |
| `IP6_PROVIDER` | `none` | Default: `none`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
