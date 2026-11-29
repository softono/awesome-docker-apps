# Prefect

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Prefect is an orchestration and observability platform that empowers developers to build and scale workflows quickly.

- **Documentation**: https://www.prefect.io/
- **Category**: `automation`
- **Tags**: workflow, orchestration, data-pipeline, python, automation, data-processing, data-integration, etl

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir prefect-main && cd prefect-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/prefect-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/prefect-main/.env.example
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
| `prefect` | `prefecthq/prefect:3-latest` | `127.0.0.1:4200:4200` |
| `postgresql` | `postgres:16-alpine` | `-` |
| `agent` | `prefecthq/prefect:3-python3.12` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_PREFECT` | `http://127.0.0.1:4200` | Public/local URL for the service. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `prefect` | Default: `prefect`. |
| `SERVICE_PASSWORD_APIKEY` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `PREFECT_EXPERIMENTAL_WARN` | `false` | Default: `false`. |
| `PREFECT_EXPERIMENTAL_ENABLE_SCHEDULE_CONCURRENCY` | `false` | Default: `false`. |
| `PREFECT_RUNNER_SERVER_ENABLE` | `false` | Default: `false`. |
| `DEFAULT_POOL_NAME` | `default` | Default: `default`. |
| `DEFAULT_WORKER_NAME` | `worker1` | Default: `worker1`. |
| `DEFAULT_POOL_LIMIT` | `1` | Default: `1`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
