# Trigger

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

The open source background jobs platform for developers

- **Documentation**: https://trigger.dev/docs/self-hosting/overview
- **Category**: `automation`
- **Tags**: background-jobs, typescript, javascript, scheduling, workflows, automation, tasks, queues

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir trigger-main && cd trigger-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/trigger-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/trigger-main/.env.example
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
| `trigger` | `ghcr.io/triggerdotdev/trigger.dev:v4.8.5` | `127.0.0.1:3000:3000` |
| `supervisor` | `ghcr.io/triggerdotdev/supervisor:v4.8.5` | `-` |
| `docker-proxy` | `tecnativa/docker-socket-proxy:v0.5.0` | `-` |
| `postgresql` | `postgres:16-alpine` | `-` |
| `redis` | `redis:7-alpine` | `-` |
| `clickhouse` | `clickhouse/clickhouse-server:26.2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_TRIGGER` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_PASSWORD_64_SESSION` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_PASSWORD_64_MAGICLINK` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_PASSWORD_ENCRYPTIONKEY` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_64_WORKERSECRET` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `TRIGGER_WORKER_TOKEN` | `file:///home/node/shared/worker_token` | Default: `file:///home/node/shared/worker_token`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `trigger-db` | Default: `trigger-db`. |
| `DEV_OTEL_EXPORTER_OTLP_ENDPOINT` | ``(empty)`` | Optional configuration value. |
| `DEPLOY_REGISTRY_HOST` | `ghcr.io` | Default: `ghcr.io`. |
| `DEPLOY_REGISTRY_PROTOCOL` | `https` | Default: `https`. |
| `DEPLOY_REGISTRY_NAMESPACE` | `trigger` | Default: `trigger`. |
| `OBJECT_STORE_BASE_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `OBJECT_STORE_ACCESS_KEY_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `OBJECT_STORE_SECRET_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_USER_CLICKHOUSE` | `clickhouse` | Username for clickhouse. |
| `SERVICE_PASSWORD_64_CLICKHOUSE` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `DEFAULT_ORG_EXECUTION_CONCURRENCY_LIMIT` | `300` | Default: `300`. |
| `DEFAULT_ENV_EXECUTION_CONCURRENCY_LIMIT` | `100` | Default: `100`. |
| `AUTH_GITHUB_CLIENT_ID` | ``(empty)`` | Optional configuration value. |
| `AUTH_GITHUB_CLIENT_SECRET` | ``(empty)`` | Optional configuration value. |
| `EMAIL_TRANSPORT` | `smtp` | Default: `smtp`. |
| `RESEND_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_USER` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_SECURE` | ``(empty)`` | Required configuration value (set before starting). |
| `FROM_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |
| `REPLY_TO_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |
| `WHITELISTED_EMAILS` | ``(empty)`` | Required configuration value (set before starting). |
| `ADMIN_EMAILS` | ``(empty)`` | Required configuration value (set before starting). |
| `INTERNAL_OTEL_TRACE_LOGGING_ENABLED` | `0` | Default: `0`. |
| `TRIGGER_TELEMETRY_DISABLED` | `true` | Default: `true`. |
| `TRIGGER_WORKLOAD_API_DOMAIN` | ``(empty)`` | Required configuration value (set before starting). |
| `DOCKER_RUNNER_NETWORKS` | ``(empty)`` | Required configuration value (set before starting). |
| `DOCKER_AUTOREMOVE_EXITED_CONTAINERS` | `1` | Default: `1`. |
| `DEPLOY_REGISTRY_USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `DEPLOY_REGISTRY_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `SUPERVISOR_DEBUG` | `0` | Default: `0`. |
| `POST` | `1` | Default: `1`. |
| `CONTAINERS` | `1` | Default: `1`. |
| `IMAGES` | `1` | Default: `1`. |
| `INFO` | `1` | Default: `1`. |
| `NETWORKS` | `1` | Default: `1`. |
| `AUTH` | `1` | Default: `1`. |
| `DISTRIBUTION` | `1` | Default: `1`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
