# Ente Photos With S3

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Ente Photos is a fully open source, End to End Encrypted alternative to Google Photos and Apple Photos.

- **Documentation**: https://help.ente.io/self-hosting/installation/compose
- **Category**: `media`
- **Tags**: photos,gallery,backup,encryption,privacy,self-hosted,google-photos,alternative

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir ente-photos-with-s3-main && cd ente-photos-with-s3-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/ente-photos-with-s3-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/ente-photos-with-s3-main/.env.example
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
| `museum` | `ghcr.io/ente/server:613c6a96390d7a624cf30b946955705d632423cc` | `127.0.0.1:8080:8080` |
| `web` | `ghcr.io/ente/web:ca03165f5e7f2a50105e6e40019c17ae6cdd934f` | `-` |
| `albums` | `ghcr.io/ente/web:ca03165f5e7f2a50105e6e40019c17ae6cdd934f` | `-` |
| `postgres` | `postgres:15-alpine` | `-` |
| `minio` | `pgsty/silo:RELEASE.2026-10-15T00-00-00Z` | `-` |
| `minio-init` | `pgsty/silo:RELEASE.2026-10-15T00-00-00Z` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `POSTGRES_DB` | `ente_db` | Default: `ente_db`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `ENTE_HTTP_USE_TLS` | `false` | Default: `false`. |
| `SERVICE_URL_ALBUMS` | `http://127.0.0.1:8080` | Public/local URL for the service. |
| `SERVICE_USER_MINIO` | `minio` | Username for minio. |
| `SERVICE_PASSWORD_MINIO` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MINIO_SERVER_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_REALBASE64_ENCRYPTION` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_REALBASE64_64_HASH` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `SERVICE_PASSWORD_64_JWT` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `ENTE_INTERNAL_ADMIN` | `1580559962386438` | Default: `1580559962386438`. |
| `ENTE_INTERNAL_DISABLE_REGISTRATION` | `false` | Default: `false`. |
| `ENTE_SMTP_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `ENTE_SMTP_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `ENTE_SMTP_USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `ENTE_SMTP_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `ENTE_SMTP_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |
| `ENTE_SMTP_SENDER_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `ENTE_SMTP_ENCRYPTION` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_URL_MUSEUM` | `http://127.0.0.1:8080` | Public/local URL for the service. |
| `SERVICE_URL_WEB` | `http://127.0.0.1:8080` | Public/local URL for the service. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
