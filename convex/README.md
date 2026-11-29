# Convex

Convex is the open-source reactive database for app developers.

- **Documentation**: https://github.com/convex/convex-backend/blob/main/self-hosted/README.md
- **Category**: `backend`
- **Tags**: database, reactive, database, ai, agents, chatbot, api, team, bot, flows

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir convex && cd convex
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/convex/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/convex/.env.example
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
| `backend` | `ghcr.io/convex/convex-backend:a9a760ca10399ed42e1b4bb87c78539a235488c7` | `127.0.0.1:3210:3210` |
| `dashboard` | `ghcr.io/convex/convex-dashboard:a9a760ca10399ed42e1b4bb87c78539a235488c7` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `INSTANCE_NAME` | `self-hosted-convex` | Default: `self-hosted-convex`. |
| `SERVICE_HEX_64_SECRET` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `CONVEX_RELEASE_VERSION_DEV` | ``(empty)`` | Optional configuration value. |
| `ACTIONS_USER_TIMEOUT_SECS` | ``(empty)`` | Optional configuration value. |
| `SERVICE_URL_BACKEND` | `http://127.0.0.1:6791` | Public/local URL for the service. |
| `SERVICE_URL_SITE` | `http://127.0.0.1:6791` | Public/local URL for the service. |
| `DATABASE_URL` | ``(empty)`` | Optional configuration value. |
| `DISABLE_BEACON` | ``(empty)`` | Required configuration value (set before starting). |
| `REDACT_LOGS_TO_CLIENT` | ``(empty)`` | Required configuration value (set before starting). |
| `DO_NOT_REQUIRE_SSL` | ``(empty)`` | Required configuration value (set before starting). |
| `POSTGRES_URL` | ``(empty)`` | Optional configuration value. |
| `MYSQL_URL` | ``(empty)`` | Optional configuration value. |
| `RUST_LOG` | `info` | Default: `info`. |
| `RUST_BACKTRACE` | ``(empty)`` | Optional configuration value. |
| `AWS_REGION` | ``(empty)`` | Optional configuration value. |
| `AWS_ACCESS_KEY_ID` | ``(empty)`` | Optional configuration value. |
| `AWS_SECRET_ACCESS_KEY` | ``(empty)`` | Optional configuration value. |
| `AWS_SESSION_TOKEN` | ``(empty)`` | Optional configuration value. |
| `AWS_S3_FORCE_PATH_STYLE` | ``(empty)`` | Optional configuration value. |
| `AWS_S3_DISABLE_SSE` | ``(empty)`` | Optional configuration value. |
| `AWS_S3_DISABLE_CHECKSUMS` | ``(empty)`` | Optional configuration value. |
| `S3_STORAGE_EXPORTS_BUCKET` | ``(empty)`` | Optional configuration value. |
| `S3_STORAGE_SNAPSHOT_IMPORTS_BUCKET` | ``(empty)`` | Optional configuration value. |
| `S3_STORAGE_MODULES_BUCKET` | ``(empty)`` | Optional configuration value. |
| `S3_STORAGE_FILES_BUCKET` | ``(empty)`` | Optional configuration value. |
| `S3_STORAGE_SEARCH_BUCKET` | ``(empty)`` | Optional configuration value. |
| `S3_ENDPOINT_URL` | ``(empty)`` | Optional configuration value. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
