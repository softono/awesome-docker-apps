# Wakapi

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

A minimalist, self-hosted WakaTime-compatible backend for coding statistics

- **Documentation**: https://wakapi.dev/
- **Category**: `analytics`
- **Tags**: productivity, self-hosted, developer-tools, time-tracker, wakatime, wakatime-api, coding-statistics, statistics, timetracking, analytics

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir wakapi-main && cd wakapi-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/wakapi-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/wakapi-main/.env.example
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
| `wakapi` | `ghcr.io/muety/wakapi:2.18.2` | `127.0.0.1:3000:3000` |
| `postgres` | `postgres:17-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TIMEZONE` | `Europe/Berlin` | Default: `Europe/Berlin`. |
| `WAKAPI_ENVIRONMENT` | `production` | Default: `production`. |
| `SERVICE_BASE64_64_PASSWORDSALT` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `WAKAPI_SECURITY_EXPOSE_METRICS` | `false` | Default: `false`. |
| `WAKAPI_DB_NAME` | `wakapi` | Default: `wakapi`. |
| `SERVICE_USER_DATABASE` | `admin` | Default username. |
| `SERVICE_PASSWORD_DATABASE` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `WAKAPI_DB_HOST` | `postgres` | Default: `postgres`. |
| `WAKAPI_DB_PORT` | `5432` | Default: `5432`. |
| `WAKAPI_MAIL_ENABLED` | `false` | Default: `false`. |
| `WAKAPI_MAIL_SENDER` | ``(empty)`` | Required configuration value (set before starting). |
| `WAKAPI_MAIL_SMTP_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `WAKAPI_MAIL_SMTP_PORT` | `587` | Default: `587`. |
| `WAKAPI_MAIL_SMTP_USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `WAKAPI_MAIL_SMTP_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `WAKAPI_MAIL_SMTP_TLS` | `true` | Default: `true`. |
| `WAKAPI_ALLOW_SIGNUP` | `true` | Default: `true`. |
| `WAKAPI_LEADERBOARD_ENABLED` | `true` | Default: `true`. |
| `WAKAPI_DISABLE_FRONTPAGE` | `true` | Default: `true`. |
| `WAKAPI_PUBLIC_URL` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
