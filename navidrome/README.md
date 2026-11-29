# Navidrome

Standalone server, that allows you to browse and listen to your music collection using a web browser or any Subsonic-compatible client.

- **Documentation**: https://www.navidrome.org/docs/
- **Category**: `media`
- **Tags**: media, server, music, subsonic

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh navidrome
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 navidrome
   ```

2. **Start the service:**
   ```bash
   cd navidrome
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `navidrome` | `deluan/navidrome:0.64.2` | `127.0.0.1:4533:4533` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_NAVIDROME` | `http://127.0.0.1:4533` | Public/local URL for the service. |
| `ND_SCANSCHEDULE` | `1h` | Default: `1h`. |
| `ND_LOGLEVEL` | `info` | Default: `info`. |
| `ND_SESSIONTIMEOUT` | `24h` | Default: `24h`. |
| `ND_ENABLEINSIGHTSCOLLECTOR` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
