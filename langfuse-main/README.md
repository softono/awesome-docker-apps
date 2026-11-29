# Langfuse

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Langfuse is an open-source LLM engineering platform that helps teams collaboratively debug, analyze, and iterate on their LLM applications.

- **Documentation**: https://langfuse.com/docs
- **Category**: `ai`
- **Tags**: ai, qdrant, weaviate, langchain, openai, gpt, llm, lmops, langfuse, llmops, tracing, observation, metrics

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir langfuse-main && cd langfuse-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/langfuse-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/langfuse-main/.env.example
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
| `langfuse` | `langfuse/langfuse:4` | `127.0.0.1:3000:3000` |
| `langfuse-worker` | `langfuse/langfuse-worker:4` | `-` |
| `postgres` | `postgres:17-alpine` | `-` |
| `redis` | `redis:8` | `-` |
| `clickhouse` | `clickhouse/clickhouse-server:26.10.4.207` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_LANGFUSE` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `langfuse-db` | Default: `langfuse-db`. |
| `SERVICE_PASSWORD_SALT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_HEX_64_ENCRYPTIONKEY` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `TELEMETRY_ENABLED` | `false` | Default: `false`. |
| `LANGFUSE_ENABLE_EXPERIMENTAL_FEATURES` | `false` | Default: `false`. |
| `SERVICE_USER_CLICKHOUSE` | `clickhouse` | Username for clickhouse. |
| `SERVICE_PASSWORD_CLICKHOUSE` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `LANGFUSE_USE_AZURE_BLOB` | `false` | Default: `false`. |
| `LANGFUSE_S3_EVENT_UPLOAD_BUCKET` | `langfuse` | Default: `langfuse`. |
| `LANGFUSE_S3_EVENT_UPLOAD_REGION` | `auto` | Default: `auto`. |
| `LANGFUSE_S3_EVENT_UPLOAD_ACCESS_KEY_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `LANGFUSE_S3_EVENT_UPLOAD_SECRET_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `LANGFUSE_S3_EVENT_UPLOAD_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `LANGFUSE_S3_EVENT_UPLOAD_FORCE_PATH_STYLE` | `true` | Default: `true`. |
| `LANGFUSE_S3_EVENT_UPLOAD_PREFIX` | `events/` | Default: `events/`. |
| `LANGFUSE_S3_MEDIA_UPLOAD_BUCKET` | `langfuse` | Default: `langfuse`. |
| `LANGFUSE_S3_MEDIA_UPLOAD_REGION` | `auto` | Default: `auto`. |
| `LANGFUSE_S3_MEDIA_UPLOAD_ACCESS_KEY_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `LANGFUSE_S3_MEDIA_UPLOAD_SECRET_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `LANGFUSE_S3_MEDIA_UPLOAD_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `LANGFUSE_S3_MEDIA_UPLOAD_FORCE_PATH_STYLE` | `true` | Default: `true`. |
| `LANGFUSE_S3_MEDIA_UPLOAD_PREFIX` | `media/` | Default: `media/`. |
| `LANGFUSE_S3_BATCH_EXPORT_ENABLED` | `false` | Default: `false`. |
| `LANGFUSE_S3_BATCH_EXPORT_BUCKET` | `langfuse` | Default: `langfuse`. |
| `LANGFUSE_S3_BATCH_EXPORT_PREFIX` | `exports/` | Default: `exports/`. |
| `LANGFUSE_S3_BATCH_EXPORT_REGION` | `auto` | Default: `auto`. |
| `LANGFUSE_S3_BATCH_EXPORT_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `LANGFUSE_S3_BATCH_EXPORT_EXTERNAL_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `LANGFUSE_S3_BATCH_EXPORT_ACCESS_KEY_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `LANGFUSE_S3_BATCH_EXPORT_SECRET_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `LANGFUSE_S3_BATCH_EXPORT_FORCE_PATH_STYLE` | `true` | Default: `true`. |
| `LANGFUSE_INGESTION_QUEUE_DELAY_MS` | `1` | Default: `1`. |
| `LANGFUSE_INGESTION_CLICKHOUSE_WRITE_INTERVAL_MS` | `1000` | Default: `1000`. |
| `SERVICE_PASSWORD_REDIS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `EMAIL_FROM_ADDRESS` | `admin@example.com` | Default: `admin@example.com`. |
| `SMTP_CONNECTION_URL` | ``(empty)`` | Optional configuration value. |
| `SERVICE_BASE64_NEXTAUTHSECRET` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `AUTH_DISABLE_SIGNUP` | `true` | Default: `true`. |
| `HOSTNAME` | `0.0.0.0` | Default: `0.0.0.0`. |
| `LANGFUSE_INIT_ORG_ID` | `my-org` | Default: `my-org`. |
| `LANGFUSE_INIT_ORG_NAME` | `My Org` | Default: `My Org`. |
| `LANGFUSE_INIT_PROJECT_ID` | `my-project` | Default: `my-project`. |
| `LANGFUSE_INIT_PROJECT_NAME` | `My Project` | Default: `My Project`. |
| `LANGFUSE_INIT_USER_EMAIL` | `admin@example.com` | Default: `admin@example.com`. |
| `SERVICE_USER_LANGFUSE` | `admin` | Default username. |
| `SERVICE_PASSWORD_LANGFUSE` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `CLICKHOUSE_DB` | `default` | Default: `default`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
