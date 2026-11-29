# Calcom

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Scheduling infrastructure for everyone.

- **Documentation**: https://cal.com/docs/developing/introduction
- **Category**: `productivity`
- **Tags**: calcom,calendso,scheduling,open,source

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir calcom-main && cd calcom-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/calcom-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/calcom-main/.env.example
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
| `calcom` | `calcom.docker.scarf.sh/calcom/cal.com:v6.2.0` | `127.0.0.1:3000:3000` |
| `postgresql` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_CALCOM` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_BASE64_CALCOMSECRET` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_BASE64_CALCOMKEY` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `calendso` | Default: `calendso`. |
| `DATABASE_HOST` | `postgresql` | Default: `postgresql`. |
| `EMAIL_FROM` | ``(empty)`` | Required configuration value (set before starting). |
| `EMAIL_FROM_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `EMAIL_SERVER_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `EMAIL_SERVER_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `EMAIL_SERVER_USER` | ``(empty)`` | Required configuration value (set before starting). |
| `EMAIL_SERVER_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
