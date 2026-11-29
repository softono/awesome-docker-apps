# Sonarr

Sonarr⁠ (formerly NZBdrone) is a PVR for usenet and bittorrent users. It can monitor multiple RSS feeds for new episodes of your favorite shows and will grab, sort and rename them. It can also be configured to automatically upgrade the quality of files already downloaded when a better quality format becomes available.

- **Documentation**: https://hub.docker.com/r/linuxserver/sonarr
- **Category**: `media`
- **Tags**: media, server, tv

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh sonarr
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 sonarr
   ```

2. **Start the service:**
   ```bash
   cd sonarr
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `sonarr` | `lscr.io/linuxserver/sonarr:4.0.20.3014-ls5` | `127.0.0.1:8989:8989` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `America/Toronto` | Default: `America/Toronto`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
