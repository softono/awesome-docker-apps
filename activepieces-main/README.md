# Activepieces

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Open source no-code business automation.

- **Documentation**: https://www.activepieces.com/docs/getting-started/introduction
- **Category**: `automation`
- **Tags**: workflow, automation, no code, open source

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir activepieces-main && cd activepieces-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/activepieces-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/activepieces-main/.env.example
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
| `activepieces` | `ghcr.io/activepieces/activepieces:0.93.0` | `127.0.0.1:80:80` |
| `postgres` | `postgres:18-alpine` | `-` |
| `redis` | `redis:7-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `AP_ENGINE_EXECUTABLE_PATH` | `dist/packages/engine/main.js` | Default: `dist/packages/engine/main.js`. |
| `AP_ENVIRONMENT` | `prod` | Default: `prod`. |
| `AP_EXECUTION_MODE` | `UNSANDBOXED` | Default: `UNSANDBOXED`. |
| `SERVICE_URL_ACTIVEPIECES` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `POSTGRES_DB` | `activepieces` | Default: `activepieces`. |
| `POSTGRES_HOST` | `postgres` | Default: `postgres`. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_PORT` | `5432` | Default: `5432`. |
| `REDIS_HOST` | `redis` | Default: `redis`. |
| `REDIS_PORT` | `6379` | Default: `6379`. |
| `AP_FLOW_TIMEOUT_SECONDS` | `600` | Default: `600`. |
| `AP_TELEMETRY_ENABLED` | `false` | Default: `false`. |
| `AP_TEMPLATES_SOURCE_URL` | `https://cloud.activepieces.com/api/v1/flow-templates` | Default: `https://cloud.activepieces.com/api/v1/flow-templates`. |
| `AP_TRIGGER_DEFAULT_POLL_INTERVAL` | `5` | Default: `5`. |
| `AP_SIGN_UP_ENABLED` | `true` | Default: `true`. |
| `AP_WEBHOOK_TIMEOUT_SECONDS` | `30` | Default: `30`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
