# Metube

A web GUI for youtube-dl with playlist support. It enables you to effortlessly download videos from YouTube and dozens of other sites.

- **Documentation**: https://github.com/alexta69/metube
- **Category**: `media`
- **Tags**: youtube, download, videos, playlist

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh metube
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 metube
   ```

2. **Start the service:**
   ```bash
   cd metube
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `metube` | `ghcr.io/alexta69/metube:2026.11.14` | `127.0.0.1:8081:8081` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
