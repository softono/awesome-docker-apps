# Dokuwiki

A lightweight and easy-to-use wiki platform for creating and managing documentation and knowledge bases.

- **Documentation**: https://www.dokuwiki.org/
- **Category**: `cms`
- **Tags**: wiki, documentation, knowledge, base

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh dokuwiki
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 dokuwiki
   ```

2. **Start the service:**
   ```bash
   cd dokuwiki
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `dokuwiki` | `lscr.io/linuxserver/dokuwiki:version-2026-07-14c` | `127.0.0.1:80:80` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
