# Appflowy

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

AppFlowy is the AI collaborative workspace where you achieve more without losing control of your data.

- **Documentation**: https://docs.appflowy.io/docs/documentation/appflowy-cloud
- **Category**: `productivity`
- **Tags**: appflowy,notion,open-source,productivity,notes,ai,self-hosted

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir appflowy-main && cd appflowy-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/appflowy-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/appflowy-main/.env.example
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
| `nginx` | `nginx:1.31.8` | `127.0.0.1:80:80` |
| `appflowy_web` | `appflowyinc/appflowy_web:0.20.14` | `-` |
| `appflowy_cloud` | `appflowyinc/appflowy_cloud:0.21.7` | `-` |
| `gotrue` | `appflowyinc/gotrue:0.20.6` | `-` |
| `admin_frontend` | `appflowyinc/admin_frontend:0.20.3` | `-` |
| `ai` | `appflowyinc/appflowy_ai:0.21.7` | `-` |
| `appflowy_worker` | `appflowyinc/appflowy_worker:0.21.7` | `-` |
| `appflowy_search` | `appflowyinc/appflowy_search:0.21.7` | `-` |
| `minio` | `pgsty/silo:RELEASE.2026-10-15T00-00-00Z` | `-` |
| `postgres` | `pgvector/pgvector:0.8.7-pg16` | `-` |
| `redis` | `redis:8.4.8-alpine3.22` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_ADMIN` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `RUST_LOG` | `info` | Default: `info`. |
| `SERVICE_FQDN_ADMIN` | `localhost` | Domain/hostname for the service. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `appflowy` | Default: `appflowy`. |
| `SERVICE_PASSWORD_JWT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `APPFLOWY_S3_CREATE_BUCKET` | `true` | Default: `true`. |
| `SERVICE_USER_MINIO` | `minio` | Username for minio. |
| `SERVICE_PASSWORD_MINIO` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `APPFLOWY_S3_BUCKET` | `appflowy` | Default: `appflowy`. |
| `APPFLOWY_S3_REGION` | `us-east-1` | Default: `us-east-1`. |
| `APPFLOWY_MAILER_SMTP_HOST` | `smtp.gmail.com` | Default: `smtp.gmail.com`. |
| `APPFLOWY_MAILER_SMTP_PORT` | `587` | Default: `587`. |
| `APPFLOWY_MAILER_SMTP_USERNAME` | `notify@appflowy.io` | Default: `notify@appflowy.io`. |
| `APPFLOWY_MAILER_SMTP_EMAIL` | `notify@appflowy.io` | Default: `notify@appflowy.io`. |
| `APPFLOWY_MAILER_SMTP_PASSWORD` | `email_sender_password` | Default: `email_sender_password`. |
| `APPFLOWY_MAILER_SMTP_TLS_KIND` | `none` | Default: `none`. |
| `AI_OPENAI_API_KEY` | ``(empty)`` | Optional configuration value. |
| `SERVICE_URL_APPFLOWYWEB` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `ASSEMBLYAI_API_KEY` | ``(empty)`` | Optional configuration value. |
| `ASSEMBLYAI_API_BASE` | `https://api.assemblyai.com/v2` | Default: `https://api.assemblyai.com/v2`. |
| `ASSEMBLYAI_STREAMING_API_BASE` | `https://streaming.assemblyai.com/v3` | Default: `https://streaming.assemblyai.com/v3`. |
| `APPFLOWY_SEARCH_REQUEST_TIMEOUT_SECS` | `10` | Default: `10`. |
| `AI_ENABLED` | `true` | Default: `true`. |
| `SIGNUP_WHITELIST_ENABLED` | `false` | Default: `false`. |
| `GUEST_INVITES_REQUIRE_ADMIN_APPROVAL` | `false` | Default: `false`. |
| `GOTRUE_ADMIN_EMAIL` | `admin@example.com` | Default: `admin@example.com`. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `GOTRUE_JWT_EXP` | `7200` | Default: `7200`. |
| `GOTRUE_SMTP_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `GOTRUE_SMTP_PORT` | `587` | Default: `587`. |
| `GOTRUE_SMTP_USER` | ``(empty)`` | Required configuration value (set before starting). |
| `GOTRUE_SMTP_PASS` | ``(empty)`` | Required configuration value (set before starting). |
| `GOTRUE_SMTP_ADMIN_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |
| `AZURE_OPENAI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `AZURE_OPENAI_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `AZURE_OPENAI_API_VERSION` | ``(empty)`` | Required configuration value (set before starting). |
| `APPFLOWY_INDEXER_DATABASE_ENABLED` | `false` | Default: `false`. |
| `APPFLOWY_KEYWORD_SEARCH_ENABLED` | `true` | Default: `true`. |
| `APPFLOWY_KEYWORD_INDEX_MAP_SIZE_BYTES` | `2147483648` | Default: `2147483648`. |

## Included Files

- `nginx/nginx.conf`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
