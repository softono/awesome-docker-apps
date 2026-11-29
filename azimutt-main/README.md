# Azimutt

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Next-Gen ERD: Design, Explore, Document and Analyze your database.

- **Documentation**: https://docs.azimutt.app/
- **Category**: `productivity`
- **Tags**: erd, entity-relationship diagram, database tool, database schema, diagram

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir azimutt-main && cd azimutt-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/azimutt-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/azimutt-main/.env.example
   ```

2. **Configure `.env`:**
   ```bash
   cp .env.example .env
   ```
   Open `.env` and customize domains, ports, or credentials. If the file contains any `generate_random_key:<type>|<length>` placeholders, replace them with your own secure random values (for example using `openssl rand -hex 16`).

3. **Start the service:**
   ```bash
   docker compose up -d
   ```

### Method 2: Clone the Full Repository

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh azimutt
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 azimutt
   ```

2. **Start the service:**
   ```bash
   cd azimutt
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `postgres` | `postgres:15` | `127.0.0.1:4000:4000` |
| `minio` | `pgsty/silo:RELEASE.2026-10-15T00-00-00Z` | `-` |
| `createbuckets` | `pgsty/silo:RELEASE.2026-10-15T00-00-00Z` | `-` |
| `smtp` | `bytemark/smtp:latest` | `-` |
| `backend` | `ghcr.io/azimuttapp/azimutt:main` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `POSTGRES_DB` | `azimutt` | Default: `azimutt`. |
| `RELAY_PORT` | `587` | Default: `587`. |
| `PORT` | `4000` | Default: `4000`. |
| `SERVICE_BASE64_64_AZIMUTT` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `FILE_STORAGE_ADAPTER` | `s3` | Default: `s3`. |
| `AUTH_PASSWORD` | `true` | Default: `true`. |
| `SKIP_ONBOARDING_FUNNEL` | `true` | Default: `true`. |
| `SKIP_EMAIL_CONFIRMATION` | `true` | Default: `true`. |
| `PUBLIC_SITE` | `false` | Default: `false`. |
| `S3_BUCKET` | ``(empty)`` | Required configuration value (set before starting). |
| `S3_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `S3_KEY_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `S3_KEY_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `EMAIL_ADAPTER` | `smtp` | Default: `smtp`. |
| `SMTP_PORT` | `587` | Default: `587`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
