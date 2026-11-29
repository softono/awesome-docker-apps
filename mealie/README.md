# Mealie

A recipe manager and meal planner.

- **Documentation**: https://docs.mealie.io/
- **Category**: `productivity`
- **Tags**: recipe manager, meal planner, cooking, food

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh mealie
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 mealie
   ```

2. **Start the service:**
   ```bash
   cd mealie
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `mealie` | `ghcr.io/mealie-recipes/mealie:v3.31.0` | `127.0.0.1:9000:9000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `ALLOW_SIGNUP` | `true` | Default: `true`. |
| `PUID` | `1000` | Default: `1000`. |
| `PGID` | `1000` | Default: `1000`. |
| `TZ` | `Europe/Berlin` | Default: `Europe/Berlin`. |
| `MAX_WORKERS` | `1` | Default: `1`. |
| `WEB_CONCURRENCY` | `1` | Default: `1`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
