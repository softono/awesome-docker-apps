# Bugsink

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Self-hosted Error Tracking.

- **Documentation**: https://www.bugsink.com/docs/
- **Category**: `monitoring`
- **Tags**: python, error-tracking, django, postgresql

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir bugsink-main && cd bugsink-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/bugsink-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/bugsink-main/.env.example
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
| `postgres` | `postgres:17-alpine` | `127.0.0.1:8000:8000` |
| `web` | `bugsink/bugsink:2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `bugsink` | Default: `bugsink`. |
| `BUGSINK_ADMIN_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |
| `SITE_TITLE` | `Bugsink` | Default: `Bugsink`. |
| `TIME_ZONE` | `UTC` | Default: `UTC`. |
| `PHONEHOME` | `False` | Default: `False`. |
| `EMAIL_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `EMAIL_PORT` | `587` | Default: `587`. |
| `EMAIL_HOST_USER` | ``(empty)`` | Required configuration value (set before starting). |
| `EMAIL_HOST_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `EMAIL_USE_TLS` | `True` | Default: `True`. |
| `EMAIL_USE_SSL` | `False` | Default: `False`. |
| `DEFAULT_FROM_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
