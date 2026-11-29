# Overseerr

Seerr (formerly Overseerr) is a request management and media discovery tool for Jellyfin, Plex, and Emby.

- **Documentation**: https://docs.seerr.dev/getting-started/docker
- **Category**: `media`
- **Tags**: media,request,plex,jellyfin,emby,sonarr,radarr,seerr

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh overseerr
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 overseerr
   ```

2. **Start the service:**
   ```bash
   cd overseerr
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `overseerr` | `ghcr.io/seerr-team/seerr:v3.5.2` | `127.0.0.1:5055:5055` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `LOG_LEVEL` | `info` | Default: `info`. |
| `TZ` | `America/Toronto` | Default: `America/Toronto`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
