# Backrest

Backrest is a web UI and orchestrator for restic backup.

- **Documentation**: https://garethgeorge.github.io/backrest/
- **Category**: `storage`
- **Tags**: backup,restic,backrest,storage,recovery

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh backrest
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 backrest
   ```

2. **Start the service:**
   ```bash
   cd backrest
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `backrest` | `ghcr.io/garethgeorge/backrest:v1.14.1-alpine` | `127.0.0.1:9898:9898` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `UTC` | Default: `UTC`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
