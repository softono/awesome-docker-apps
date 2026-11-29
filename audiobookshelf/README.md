# Audiobookshelf

Self-hosted audiobook, ebook, and podcast server

- **Documentation**: https://www.audiobookshelf.org/
- **Category**: `media`
- **Tags**: audiobooks, ebooks, podcasts, server, self-hosted

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh audiobookshelf
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 audiobookshelf
   ```

2. **Start the service:**
   ```bash
   cd audiobookshelf
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `audiobookshelf` | `ghcr.io/advplyr/audiobookshelf:2.37.2` | `127.0.0.1:80:80` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TIMEZONE` | `America/Toronto` | Default: `America/Toronto`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
