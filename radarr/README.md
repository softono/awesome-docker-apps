# Radarr

Radarr⁠ - A fork of Sonarr to work with movies à la Couchpotato.

- **Documentation**: https://hub.docker.com/r/linuxserver/radarr
- **Category**: `media`
- **Tags**: media, server, movies

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh radarr
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 radarr
   ```

2. **Start the service:**
   ```bash
   cd radarr
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `radarr` | `lscr.io/linuxserver/radarr:7.0.3` | `127.0.0.1:7878:7878` |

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
