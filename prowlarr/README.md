# Prowlarr

Prowlarr⁠ is a indexer manager/proxy built on the popular arr .net/reactjs base stack to integrate with your various PVR apps.

- **Documentation**: https://hub.docker.com/r/linuxserver/prowlarr
- **Category**: `media`
- **Tags**: media, server, movies, tv, indexer, torrent, nzb, usenet

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh prowlarr
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 prowlarr
   ```

2. **Start the service:**
   ```bash
   cd prowlarr
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `prowlarr` | `lscr.io/linuxserver/prowlarr:2.7.0.5723-ls168` | `127.0.0.1:9696:9696` |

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
