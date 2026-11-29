# Dify

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Dify is an open-source LLM app development platform. Dify's intuitive interface combines AI workflow, RAG pipeline, agent capabilities, model management, observability features and more, letting you quickly go from prototype to production.

- **Documentation**: https://docs.dify.ai
- **Category**: `ai`
- **Tags**: ai, weaviate, openai, gpt, llm, lmops, dify, redis, postgres, qdrant, RAG, agent

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir dify-main && cd dify-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/dify-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/dify-main/.env.example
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
| `init_permissions` | `busybox:latest` | `127.0.0.1:80:80` |
| `api` | `langgenius/dify-api:1.19.0` | `-` |
| `worker` | `langgenius/dify-api:1.19.0` | `-` |
| `worker_beat` | `langgenius/dify-api:1.19.0` | `-` |
| `web` | `langgenius/dify-web:1.19.0` | `-` |
| `db` | `postgres:15-alpine` | `-` |
| `redis` | `redis:6-alpine` | `-` |
| `sandbox` | `langgenius/dify-sandbox:0.2.15` | `-` |
| `plugin_daemon` | `langgenius/dify-plugin-daemon:0.6.14-local` | `-` |
| `agent_backend` | `langgenius/dify-agent-backend:1.19.0` | `-` |
| `local_sandbox` | `langgenius/dify-agent-local-sandbox:1.19.0` | `-` |
| `agent_ssrf_proxy` | `ubuntu/squid:latest` | `-` |
| `ssrf_proxy` | `ubuntu/squid:latest` | `-` |
| `nginx` | `nginx:latest` | `-` |
| `weaviate` | `cr.weaviate.io/semitechnologies/weaviate:1.39.13` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `LOG_LEVEL` | `INFO` | Default: `INFO`. |
| `DEBUG` | `false` | Default: `false`. |
| `FLASK_DEBUG` | `false` | Default: `false`. |
| `CONSOLE_WEB_URL` | ``(empty)`` | Optional configuration value. |
| `CONSOLE_API_URL` | ``(empty)`` | Optional configuration value. |
| `SERVICE_API_URL` | ``(empty)`` | Optional configuration value. |
| `APP_WEB_URL` | ``(empty)`` | Optional configuration value. |
| `SERVICE_URL_DIFY` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `INTERNAL_FILES_URL` | `http://api:5001` | Default: `http://api:5001`. |
| `MIGRATION_ENABLED` | `true` | Default: `true`. |
| `CONSOLE_CORS_ALLOW_ORIGINS` | `*` | Default: `*`. |
| `WEB_API_CORS_ALLOW_ORIGINS` | `*` | Default: `*`. |
| `SERVER_WORKER_CLASS` | `gevent` | Default: `gevent`. |
| `GUNICORN_TIMEOUT` | `360` | Default: `360`. |
| `CELERY_WORKER_AMOUNT` | `4` | Default: `4`. |
| `RESPECT_XFORWARD_HEADERS_ENABLED` | `true` | Default: `true`. |
| `REDIS_KEEPALIVE` | `true` | Default: `true`. |
| `STORAGE_TYPE` | `opendal` | Default: `opendal`. |
| `OPENDAL_SCHEME` | `fs` | Default: `fs`. |
| `OPENDAL_FS_ROOT` | `storage` | Default: `storage`. |
| `PLUGIN_DAEMON_TIMEOUT` | `600.0` | Default: `600.0`. |
| `PLUGIN_MAX_PACKAGE_SIZE` | `52428800` | Default: `52428800`. |
| `MARKETPLACE_ENABLED` | `true` | Default: `true`. |
| `MARKETPLACE_API_URL` | `https://marketplace.dify.ai` | Default: `https://marketplace.dify.ai`. |
| `NEXT_PUBLIC_ENABLE_AGENT_V2` | `true` | Default: `true`. |
| `MAIL_TYPE` | ``(empty)`` | Optional configuration value. |
| `MAIL_DEFAULT_SEND_FROM` | ``(empty)`` | Optional configuration value. |
| `SMTP_SERVER` | ``(empty)`` | Optional configuration value. |
| `SMTP_PORT` | `465` | Default: `465`. |
| `SMTP_USERNAME` | ``(empty)`` | Optional configuration value. |
| `SMTP_PASSWORD` | ``(empty)`` | Optional configuration value. |
| `SMTP_USE_TLS` | `true` | Default: `true`. |
| `SMTP_OPPORTUNISTIC_TLS` | `false` | Default: `false`. |
| `API_SENTRY_DSN` | ``(empty)`` | Optional configuration value. |
| `APP_API_URL` | ``(empty)`` | Optional configuration value. |
| `MARKETPLACE_URL` | `https://marketplace.dify.ai` | Default: `https://marketplace.dify.ai`. |
| `TEXT_GENERATION_TIMEOUT_MS` | `60000` | Default: `60000`. |
| `ALLOW_EMBED` | `false` | Default: `false`. |
| `CSP_WHITELIST` | ``(empty)`` | Optional configuration value. |
| `WEB_SENTRY_DSN` | ``(empty)`` | Optional configuration value. |
| `NEXT_TELEMETRY_DISABLED` | `1` | Default: `1`. |
| `POSTGRES_MAX_CONNECTIONS` | `200` | Default: `200`. |
| `POSTGRES_SHARED_BUFFERS` | `128MB` | Default: `128MB`. |
| `POSTGRES_WORK_MEM` | `4MB` | Default: `4MB`. |
| `POSTGRES_MAINTENANCE_WORK_MEM` | `64MB` | Default: `64MB`. |
| `POSTGRES_EFFECTIVE_CACHE_SIZE` | `4096MB` | Default: `4096MB`. |
| `SANDBOX_GIN_MODE` | `release` | Default: `release`. |
| `SANDBOX_WORKER_TIMEOUT` | `15` | Default: `15`. |
| `SANDBOX_ENABLE_NETWORK` | `true` | Default: `true`. |
| `PIP_MIRROR_URL` | ``(empty)`` | Optional configuration value. |
| `FORCE_VERIFYING_SIGNATURE` | `true` | Default: `true`. |
| `PLUGIN_PYTHON_ENV_INIT_TIMEOUT` | `120` | Default: `120`. |
| `PLUGIN_MAX_EXECUTION_TIMEOUT` | `600` | Default: `600`. |
| `DIFY_AGENT_RUNTIME_BACKEND` | `local` | Default: `local`. |
| `DIFY_AGENT_E2B_API_KEY` | ``(empty)`` | Optional configuration value. |
| `SHELLCTL_ENABLE_PATH_ISOLATION` | `true` | Default: `true`. |
| `WEAVIATE_QUERY_DEFAULTS_LIMIT` | `25` | Default: `25`. |
| `WEAVIATE_DISABLE_TELEMETRY` | `false` | Default: `false`. |

## Included Files

- `volumes/sandbox/conf/config.yaml`
- `agent_backend/entrypoint.sh`
- `ssrf_proxy/squid-agent.conf`
- `ssrf_proxy/dify_common.conf`
- `ssrf_proxy/squid.conf`
- `ssrf_proxy/dify_common.conf`
- `nginx/default.conf`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
