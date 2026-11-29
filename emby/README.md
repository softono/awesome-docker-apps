# Emby

A media server software that allows you to organize, stream, and access your multimedia content effortlessly.

- **Documentation**: https://emby.media/support/articles/Home.html
- **Category**: `media`
- **Tags**: media, server, movies, tv, music

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh emby
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 emby
   ```

2. **Start the service:**
   ```bash
   cd emby
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `emby` | `lscr.io/linuxserver/emby:4.10.2` | `127.0.0.1:8096:8096` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
