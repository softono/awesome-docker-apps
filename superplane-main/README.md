# Superplane

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Open source factory for one-shot engineering

- **Documentation**: https://docs.superplane.com/
- **Category**: `automation`
- **Tags**: automation,ai,ci,workflows

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir superplane-main && cd superplane-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/superplane-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/superplane-main/.env.example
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
| `init` | `alpine:3.22` | `127.0.0.1:8000:8000` |
| `db` | `postgres:17.5` | `-` |
| `rabbitmq` | `rabbitmq:3.8.17-management-alpine` | `-` |
| `app` | `ghcr.io/superplanehq/superplane:${SUPERPLANE_VERSION:-v1.0.0}` | `-` |
| `fleet-token` | `postgres:17.5` | `-` |
| `fleet-manager` | `ghcr.io/superplanehq/fleet-manager:${FLEET_MANAGER_VERSION:-v0.1.6}-docker` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `POSTGRES_DB` | `superplane` | Default: `superplane`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_RABBITMQ` | `rabbitmq` | Username for rabbitmq. |
| `SERVICE_PASSWORD_RABBITMQ` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SUPERPLANE_VERSION` | `v1.0.0` | Default: `v1.0.0`. |
| `SERVICE_URL_APP` | `http://127.0.0.1:8000` | Public/local URL for the service. |
| `SERVICE_PASSWORD_64_JWT` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_PASSWORD_64_SESSION` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_PASSWORD_64_BLOBSIGNING` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `ENCRYPTION_MASTER_KEYS` | `env://coolify-v1:${SERVICE_REALBASE64_32_ENCRYPTION` | Default: `env://coolify-v1:${SERVICE_REALBASE64_32_ENCRYPTION`. |
| `RUNNER_VERSION` | `v0.2.1` | Default: `v0.2.1`. |
| `RESEND_API_KEY` | ``(empty)`` | Optional configuration value. |
| `EMAIL_FROM_NAME` | ``(empty)`` | Optional configuration value. |
| `EMAIL_FROM_ADDRESS` | ``(empty)`` | Optional configuration value. |
| `GITHUB_CLIENT_ID` | ``(empty)`` | Optional configuration value. |
| `GITHUB_CLIENT_SECRET` | ``(empty)`` | Optional configuration value. |
| `GOOGLE_CLIENT_ID` | ``(empty)`` | Optional configuration value. |
| `GOOGLE_CLIENT_SECRET` | ``(empty)`` | Optional configuration value. |
| `ANTHROPIC_API_KEY` | ``(empty)`` | Optional configuration value. |
| `SENTRY_DSN` | ``(empty)`` | Optional configuration value. |
| `SENTRY_ENVIRONMENT` | `single-host` | Default: `single-host`. |
| `INSTALLATION_ADMIN_TOKEN` | ``(empty)`` | Optional configuration value. |
| `FLEET_MANAGER_VERSION` | `v0.1.6` | Default: `v0.1.6`. |
| `FLEET_MANAGER_ID` | `${COMPOSE_PROJECT_NAME:-coolify` | Default: `${COMPOSE_PROJECT_NAME:-coolify`. |
| `RUNNER_FLEET_ID` | `e1-large-amd64` | Default: `e1-large-amd64`. |
| `RUNNER_ARCH` | `amd64` | Default: `amd64`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
