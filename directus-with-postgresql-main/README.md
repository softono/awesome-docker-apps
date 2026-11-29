# Directus With Postgresql

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Directus wraps databases with a dynamic API, and provides an intuitive app for managing its content.

- **Documentation**: https://directus.io
- **Category**: `cms`
- **Tags**: directus, cms, database, sql

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir directus-with-postgresql-main && cd directus-with-postgresql-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/directus-with-postgresql-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/directus-with-postgresql-main/.env.example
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
| `directus` | `directus/directus:12` | `127.0.0.1:8055:8055` |
| `postgresql` | `postgis/postgis:16-3.4-alpine` | `-` |
| `redis` | `redis:7-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `ADMIN_EMAIL` | `admin@example.com` | Default: `admin@example.com`. |
| `POSTGRESQL_DATABASE` | `directus` | Default: `directus`. |
| `IP_TRUST_PROXY` | `true` | Default: `true`. |
| `CORS_ENABLED` | `true` | Default: `true`. |
| `CORS_ORIGIN` | ``(empty)`` | Required configuration value (set before starting). |
| `CORS_METHODS` | `GET,POST,PATCH,DELETE,OPTIONS` | Default: `GET,POST,PATCH,DELETE,OPTIONS`. |
| `CORS_ALLOWED_HEADERS` | `Content-Type,Authorization` | Default: `Content-Type,Authorization`. |
| `CORS_CREDENTIALS` | `true` | Default: `true`. |
| `SERVICE_USER_POSTGRESQL` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
