# Lidarr

Lidarr - a music collection manager for Usenet and BitTorrent users

- **Documentation**: https://hub.docker.com/r/linuxserver/lidarr
- **Category**: `media`
- **Tags**: media, server, music, audio

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh lidarr
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 lidarr
   ```

2. **Start the service:**
   ```bash
   cd lidarr
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `lidarr` | `lscr.io/linuxserver/lidarr:3.1.0.4875-ls40` | `127.0.0.1:8686:8686` |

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
