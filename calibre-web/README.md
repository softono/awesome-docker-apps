# Calibre Web

Calibre-web is a web app providing a clean interface for browsing, reading and downloading eBooks.

- **Documentation**: https://github.com/linuxserver/docker-calibre-web
- **Category**: `media`
- **Tags**: calibre,calibre-web,ebook,library,epub,ereader,kindle,book,reader

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh calibre-web
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 calibre-web
   ```

2. **Start the service:**
   ```bash
   cd calibre-web
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `calibre-web` | `lscr.io/linuxserver/calibre-web:0.6.27` | `127.0.0.1:8083:8083` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `Etc/UTC` | Default: `Etc/UTC`. |
| `DOCKER_MODS` | `linuxserver/mods:universal-calibre` | Default: `linuxserver/mods:universal-calibre`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
