# Formbricks

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Open Source Survey Platform

- **Documentation**: https://formbricks.com/docs/self-hosting/setup/docker
- **Category**: `productivity`
- **Tags**: form, builder, forms, survey

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir formbricks-main && cd formbricks-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/formbricks-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/formbricks-main/.env.example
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
| `formbricks` | `ghcr.io/formbricks/formbricks:6.2.0` | `127.0.0.1:3000:3000` |
| `formbricks-migrate` | `ghcr.io/formbricks/formbricks:6.2.0` | `-` |
| `authzed-initialize` | `ghcr.io/formbricks/formbricks:6.2.0` | `-` |
| `hub-migrate` | `ghcr.io/formbricks/hub:0.14.3` | `-` |
| `hub` | `ghcr.io/formbricks/hub:0.14.3` | `-` |
| `hub-worker` | `ghcr.io/formbricks/hub:0.14.3` | `-` |
| `cube` | `ghcr.io/formbricks/cube:1.8.8-3` | `-` |
| `postgresql` | `pgvector/pgvector:0.8.7-pg18` | `-` |
| `authzed-db-bootstrap` | `pgvector/pgvector:0.8.7-pg18` | `-` |
| `spicedb-migrate` | `authzed/spicedb:v1.57.0` | `-` |
| `spicedb` | `authzed/spicedb:v1.57.0` | `-` |
| `valkey` | `valkey/valkey:9.1.2-alpine` | `-` |
| `minio` | `pgsty/silo:RELEASE.2026-10-15T00-00-00Z` | `-` |
| `minio-init` | `pgsty/silo:RELEASE.2026-10-15T00-00-00Z` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRESQL` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRESQL_DATABASE` | `formbricks` | Default: `formbricks`. |
| `SERVICE_PASSWORD_64_HUBAPIKEY` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_PASSWORD_SPICEDB` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_URL_FORMBRICKS` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_BASE64_NEXTAUTH` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_BASE64_ENCRYPTION` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_BASE64_CRON` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_PASSWORD_64_CUBEJS` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_PASSWORD_64_AUTHZEDTOKEN` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `ENTERPRISE_LICENSE_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_FROM` | `test@example.com` | Default: `test@example.com`. |
| `MAIL_FROM_NAME` | `Formbricks` | Default: `Formbricks`. |
| `SMTP_HOST` | `test.example.com` | Default: `test.example.com`. |
| `SMTP_PORT` | `587` | Default: `587`. |
| `SMTP_USER` | `test` | Default: `test`. |
| `SMTP_PASSWORD` | `test` | Default: `test`. |
| `SMTP_SECURE_ENABLED` | `0` | Default: `0`. |
| `SMTP_REJECT_UNAUTHORIZED_TLS` | `1` | Default: `1`. |
| `EMAIL_VERIFICATION_DISABLED` | `1` | Default: `1`. |
| `PASSWORD_RESET_DISABLED` | `1` | Default: `1`. |
| `EMAIL_AUTH_DISABLED` | `0` | Default: `0`. |
| `INVITE_DISABLED` | `0` | Default: `0`. |
| `ASSET_PREFIX_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `UNSPLASH_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `GITHUB_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `GITHUB_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `GOOGLE_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `GOOGLE_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `AZUREAD_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `AZUREAD_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `AZUREAD_TENANT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `OIDC_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `OIDC_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `OIDC_ISSUER` | ``(empty)`` | Required configuration value (set before starting). |
| `OIDC_DISPLAY_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `OIDC_SIGNING_ALGORITHM` | ``(empty)`` | Required configuration value (set before starting). |
| `NOTION_OAUTH_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `NOTION_OAUTH_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `GOOGLE_SHEETS_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `GOOGLE_SHEETS_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `GOOGLE_SHEETS_REDIRECT_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `AIRTABLE_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `SLACK_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `SLACK_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `PRIVACY_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `TERMS_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `IMPRINT_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `RATE_LIMITING_DISABLED` | `0` | Default: `0`. |
| `TELEMETRY_DISABLED` | `0` | Default: `0`. |
| `OTEL_EXPORTER_OTLP_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_USER_MINIO` | `minio` | Username for minio. |
| `SERVICE_PASSWORD_MINIO` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MINIO_SERVER_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `CUBEJS_DB_QUERY_TIMEOUT` | `60s` | Default: `60s`. |

## Included Files

- `cube/cube.js`
- `cube/schema/FeedbackRecords.js`
- `authzed-postgres-bootstrap.sh`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
