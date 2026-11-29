# Termix

All-in-One SSH & Remote Desktop management app.

- **Documentation**: https://docs.termix.site/install/server/docker
- **Category**: `developer-tools`
- **Tags**: ssh,terminal,remote-desktop,rdp,vnc,server-management,remote-access

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh termix
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 termix
   ```

2. **Start the service:**
   ```bash
   cd termix
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `termix` | `ghcr.io/termix-ssh/termix:26.11.1` | `127.0.0.1:8080:8080` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `LOG_LEVEL` | `info` | Default: `info`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
