# Jellyfin

Jellyfin is a media server for hosting and streaming your media collection.

- **Documentation**: https://jellyfin.org
- **Category**: `media`
- **Tags**: media, server, movies, tv, music

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh jellyfin
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 jellyfin
   ```

2. **Start the service:**
   ```bash
   cd jellyfin
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `jellyfin` | `lscr.io/linuxserver/jellyfin:10.11.8` | `127.0.0.1:8096:8096` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
