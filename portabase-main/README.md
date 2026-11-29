# Portabase

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Self-hosted database backup & monitoring platform

- **Documentation**: https://portabase.io/docs
- **Tags**: backup, database, monitoring,open-source

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir portabase-main && cd portabase-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/portabase-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/portabase-main/.env.example
   ```

2. **Configure `.env`:**

   **Option A: Automated (Recommended)** — Download and run the setup script to create `.env` and automatically generate secure random values for any `generate_random_key:<type>|<length>` placeholders (`alnum`, `hex`, or `base64`):

   **Linux / macOS / Git Bash:**
   ```bash
   curl -fsSL -o setup.sh https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.sh
   chmod +x setup.sh
   ./setup.sh
   ```

   **Windows (PowerShell):**
   ```powershell
   curl.exe -fsSL -o setup.ps1 https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.ps1
   .\setup.ps1
   ```

   **Option B: Manual** — Copy `.env.example` to `.env` and replace any `generate_random_key:<type>|<length>` placeholders manually (for example using `openssl rand -hex 16`):
   ```bash
   cp .env.example .env
   ```

   Open `.env` and customize any domains, ports, or credentials as needed.

3. **Start the service:**
   ```bash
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
