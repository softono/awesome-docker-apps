# Penpot With S3

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Penpot is the first Open Source design and prototyping platform for product teams.

- **Documentation**: https://help.penpot.app/technical-guide/getting-started/#install-with-docker
- **Category**: `productivity`
- **Tags**: penpot,design,prototyping,figma,open,source

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir penpot-with-s3-main && cd penpot-with-s3-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/penpot-with-s3-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/penpot-with-s3-main/.env.example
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
| `frontend` | `penpotapp/frontend:2.19.1` | `127.0.0.1:8080:8080` |
| `penpot-backend` | `penpotapp/backend:2.19.1` | `-` |
| `penpot-exporter` | `penpotapp/exporter:2.19.1` | `-` |
| `minio` | `pgsty/silo:RELEASE.2026-10-15T00-00-00Z` | `-` |
| `minio-init` | `pgsty/silo:RELEASE.2026-10-15T00-00-00Z` | `-` |
| `postgres` | `postgres:15` | `-` |
| `penpot-valkey` | `valkey/valkey:8.1` | `-` |
| `mailpit` | `axllent/mailpit:v1.33` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `PENPOT_BACKEND_FLAGS` | `enable-login-with-password` | Default: `enable-login-with-password`. |
| `SERVICE_REALBASE64_64_PENPOT` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `SERVICE_URL_FRONTEND_8080` | `http://127.0.0.1:8080` | Public/local URL for the service. |
| `POSTGRES_DB` | `penpot` | Default: `penpot`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `PENPOT_TELEMETRY_ENABLED` | `false` | Default: `false`. |
| `SERVICE_USER_MINIO` | `minio` | Username for minio. |
| `SERVICE_PASSWORD_MINIO` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `PENPOT_SMTP_DEFAULT_FROM` | `no-reply@example.com` | Default: `no-reply@example.com`. |
| `PENPOT_SMTP_DEFAULT_REPLY_TO` | `no-reply@example.com` | Default: `no-reply@example.com`. |
| `PENPOT_SMTP_HOST` | `mailpit` | Default: `mailpit`. |
| `PENPOT_SMTP_PORT` | `1025` | Default: `1025`. |
| `PENPOT_SMTP_USERNAME` | `penpot` | Default: `penpot`. |
| `PENPOT_SMTP_PASSWORD` | `penpot` | Default: `penpot`. |
| `PENPOT_SMTP_TLS` | `false` | Default: `false`. |
| `PENPOT_SMTP_SSL` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
