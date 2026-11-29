# Plex

Plex organizes video, music and photos from personal media libraries and streams them to smart TVs, streaming boxes and mobile devices.

- **Documentation**: https://docs.linuxserver.io/images/docker-plex/
- **Category**: `media`
- **Tags**: media, server, movies, tv, music

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh plex
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 plex
   ```

2. **Start the service:**
   ```bash
   cd plex
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `plex` | `lscr.io/linuxserver/plex:1.43.5.11079-b3b13e506-ls332` | `127.0.0.1:32400:32400` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `America/Toronto` | Default: `America/Toronto`. |
| `PLEX_CLAIM` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
