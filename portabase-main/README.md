# Portabase

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Self-hosted database backup & monitoring platform

- **Documentation**: https://portabase.io/docs
- **Tags**: backup, database, monitoring,open-source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh portabase
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 portabase
   ```

2. **Start the service:**
   ```bash
   cd portabase
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `portabase` | `portabase/portabase:1.36.2` | `127.0.0.1:80:80` |
| `postgres` | `postgres:18-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `POSTGRES_DB` | `portabase` | Default: `portabase`. |
| `PROJECT_NAME` | `Portabase` | Default: `Portabase`. |
| `TZ` | `Europe/Paris` | Default: `Europe/Paris`. |
| `LOG_LEVEL` | `info` | Default: `info`. |
| `RETENTION_CRON` | `0 7 * * *` | Default: `0 7 * * *`. |
| `STALE_BACKUP_THRESHOLD_HOURS` | `6` | Default: `6`. |
| `BACKUP_FOLDER_NAME` | `backups` | Default: `backups`. |
| `TELEMETRY` | `true` | Default: `true`. |
| `SKIP_ONBOARDING` | `false` | Default: `false`. |
| `API_ENABLED` | `false` | Default: `false`. |
| `OPENAPI_ENABLED` | `false` | Default: `false`. |
| `MCP_ENABLED` | `false` | Default: `false`. |
| `SMTP_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_USER` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_FROM` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_SECURE` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
