# Teable

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Teable is a powerful visual interface built on relational databases (PostgreSQL).

- **Documentation**: https://help.teable.io/
- **Category**: `productivity`
- **Tags**: airtable, teable, database, visual, interface, relational, postgresql

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir teable-main && cd teable-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/teable-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/teable-main/.env.example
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
| `teable` | `ghcr.io/teableio/teable:release.2026-11-13T02-21-01Z.3890` | `127.0.0.1:3000:3000` |
| `teable-db` | `postgres:15.4` | `-` |
| `teable-cache` | `redis:7.2.4` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_TEABLE` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_64_SECRET` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `TIMEZONE` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `POSTGRES_PORT` | `5432` | Default: `5432`. |
| `POSTGRES_DB` | `teable` | Default: `teable`. |
| `SERVICE_PASSWORD_REDIS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `BACKEND_MAIL_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `BACKEND_MAIL_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `BACKEND_MAIL_SECURE` | ``(empty)`` | Required configuration value (set before starting). |
| `BACKEND_MAIL_SENDER` | ``(empty)`` | Required configuration value (set before starting). |
| `BACKEND_MAIL_SENDER_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `BACKEND_MAIL_AUTH_USER` | ``(empty)`` | Required configuration value (set before starting). |
| `BACKEND_MAIL_AUTH_PASS` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
