# Open Archiver

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

A self-hosted, open-source email archiving solution with full-text search capability.

- **Documentation**: https://docs.openarchiver.com/
- **Category**: `email`
- **Tags**: email archiving,email,compliance,search

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir open-archiver-main && cd open-archiver-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/open-archiver-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/open-archiver-main/.env.example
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
| `open-archiver` | `logiclabshq/open-archiver:v0.6.2` | `127.0.0.1:3000:3000` |
| `postgres` | `postgres:17-alpine` | `-` |
| `valkey` | `valkey/valkey:8-alpine` | `-` |
| `meilisearch` | `getmeili/meilisearch:v1.38` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_HEX_64_ENCRYPTIONKEY` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `SERVICE_HEX_64_STORAGEENCRYPTIONKEY` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `PORT_BACKEND` | `4000` | Default: `4000`. |
| `PORT_FRONTEND` | `3000` | Default: `3000`. |
| `NODE_ENV` | `production` | Default: `production`. |
| `SYNC_FREQUENCY` | `* * * * *` | Default: `* * * * *`. |
| `POSTGRES_DB` | `open_archive` | Default: `open_archive`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_MEILISEARCH` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_VALKEY` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `STORAGE_TYPE` | `local` | Default: `local`. |
| `STORAGE_LOCAL_ROOT_PATH` | `/var/data/open-archiver` | Default: `/var/data/open-archiver`. |
| `BODY_SIZE_LIMIT` | `100M` | Default: `100M`. |
| `STORAGE_S3_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `STORAGE_S3_BUCKET` | ``(empty)`` | Required configuration value (set before starting). |
| `STORAGE_S3_ACCESS_KEY_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `STORAGE_S3_SECRET_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `STORAGE_S3_REGION` | ``(empty)`` | Required configuration value (set before starting). |
| `STORAGE_S3_FORCE_PATH_STYLE` | `false` | Default: `false`. |
| `SERVICE_BASE64_128_JWT` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `JWT_EXPIRES_IN` | `7d` | Default: `7d`. |
| `RATE_LIMIT_WINDOW_MS` | `60000` | Default: `60000`. |
| `RATE_LIMIT_MAX_REQUESTS` | `100` | Default: `100`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
