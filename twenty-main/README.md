# Twenty

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Twenty is a CRM designed to fit your unique business needs.

- **Documentation**: https://docs.twenty.com
- **Category**: `productivity`
- **Tags**: crm, self-hosted, dashboard

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir twenty-main && cd twenty-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/twenty-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/twenty-main/.env.example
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
| `twenty` | `twentycrm/twenty:v2.58` | `127.0.0.1:3000:3000` |
| `worker` | `twentycrm/twenty:v2.58` | `-` |
| `postgres` | `postgres:16-alpine` | `-` |
| `redis` | `redis:7-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_TWENTY` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_BASE64_32_SECRET` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_BASE64_32_ENCRYPTION` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `API_RATE_LIMITING_TTL` | `100` | Default: `100`. |
| `API_RATE_LIMITING_LIMIT` | `100` | Default: `100`. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `POSTGRES_DB` | `twenty-db` | Default: `twenty-db`. |
| `IS_SIGN_UP_DISABLED` | `false` | Default: `false`. |
| `PASSWORD_RESET_TOKEN_EXPIRES_IN` | `5m` | Default: `5m`. |
| `WORKSPACE_INACTIVE_DAYS_BEFORE_NOTIFICATION` | `7` | Default: `7`. |
| `WORKSPACE_INACTIVE_DAYS_BEFORE_DELETION` | `21` | Default: `21`. |
| `STORAGE_TYPE` | `local` | Default: `local`. |
| `EMAIL_DRIVER` | `logger` | Default: `logger`. |
| `DEBUG_MODE` | `false` | Default: `false`. |
| `TELEMETRY_ENABLED` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
