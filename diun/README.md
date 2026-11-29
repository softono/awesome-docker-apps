# Diun

Docker Image Update Notifier is a CLI application to receive notifications when a Docker image is updated on a Docker registry.

- **Documentation**: https://crazymax.dev/diun/
- **Category**: `automation`
- **Tags**: docker, notifier, slack

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh diun
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 diun
   ```

2. **Start the service:**
   ```bash
   cd diun
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `diun` | `crazymax/diun:4.33.1` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TIME_ZONE` | `Europe/Vienna` | Default: `Europe/Vienna`. |
| `LOG_LEVEL` | `info` | Default: `info`. |
| `LOG_JSON` | `false` | Default: `false`. |
| `DIUN_WATCH_WORKERS` | `20` | Default: `20`. |
| `DIUN_WATCH_SCHEDULE` | ` * */6 * * *` | Default: ` * */6 * * *`. |
| `DIUN_WATCH_JITTER` | `30s` | Default: `30s`. |
| `DIUN_PROVIDERS_DOCKER` | `true` | Default: `true`. |
| `DIUN_PROVIDERS_DOCKER_WATCHBYDEFAULT` | `true` | Default: `true`. |
| `SERVICE_WEBHOOK_URL_SLACK` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
