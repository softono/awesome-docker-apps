# N8N With Postgres Worker And Ai Assistant

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

n8n with queue mode, workers, and n8n Assistant.

- **Documentation**: https://docs.n8n.io/deploy/host-n8n/configure-n8n/set-up-n8n-assistant
- **Category**: `automation`
- **Tags**: n8n,workflow,automation,open,source,low,code,queue,worker,scalable,assistant,ai,sandbox,searxng

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir n8n-with-postgres-worker-and-ai-assistant-main && cd n8n-with-postgres-worker-and-ai-assistant-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/n8n-with-postgres-worker-and-ai-assistant-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/n8n-with-postgres-worker-and-ai-assistant-main/.env.example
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
| `n8n` | `n8nio/n8n:2.38.7` | `127.0.0.1:5678:5678` |
| `n8n-worker` | `n8nio/n8n:2.38.7` | `-` |
| `postgresql` | `postgres:16-alpine` | `-` |
| `redis` | `redis:6-alpine` | `-` |
| `task-runners` | `n8nio/runners:2.38.7` | `-` |
| `sandbox-certs` | `ghcr.io/n8n-io/n8n-sandbox-service-api:1.3.4` | `-` |
| `sandbox-api` | `ghcr.io/n8n-io/n8n-sandbox-service-api:1.3.4` | `-` |
| `sandbox-runner-1` | `ghcr.io/n8n-io/n8n-sandbox-service-runner-dind:1.3.4` | `-` |
| `searxng` | `searxng/searxng:2026.9.13-d4ce87c23` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_N8N` | `http://127.0.0.1:5678` | Public/local URL for the service. |
| `N8N_PROTOCOL` | `https` | Default: `https`. |
| `GENERIC_TIMEZONE` | `UTC` | Default: `UTC`. |
| `TZ` | `UTC` | Default: `UTC`. |
| `POSTGRES_DB` | `n8n` | Default: `n8n`. |
| `SERVICE_PASSWORD_ENCRYPTION` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `N8N_RUNNERS_BROKER_LISTEN_ADDRESS` | `0.0.0.0` | Default: `0.0.0.0`. |
| `N8N_RUNNERS_BROKER_PORT` | `5679` | Default: `5679`. |
| `N8N_NATIVE_PYTHON_RUNNER` | `true` | Default: `true`. |
| `N8N_RUNNERS_MAX_CONCURRENCY` | `5` | Default: `5`. |
| `N8N_BLOCK_ENV_ACCESS_IN_NODE` | `true` | Default: `true`. |
| `N8N_GIT_NODE_DISABLE_BARE_REPOS` | `true` | Default: `true`. |
| `N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS` | `true` | Default: `true`. |
| `N8N_PROXY_HOPS` | `1` | Default: `1`. |
| `N8N_SKIP_AUTH_ON_OAUTH_CALLBACK` | `false` | Default: `false`. |
| `N8N_INSTANCE_AI_MODEL_API_KEY` | ``(empty)`` | Optional configuration value. |
| `N8N_RUNNERS_TASK_BROKER_URI` | `http://n8n-worker:5679` | Default: `http://n8n-worker:5679`. |
| `N8N_RUNNERS_AUTO_SHUTDOWN_TIMEOUT` | `15` | Default: `15`. |

## Included Files

- `searxng-settings.yml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
