# Rallly

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Rallly is an open-source scheduling and collaboration tool designed to make organizing events and meetings easier.

- **Documentation**: https://support.rallly.co/self-hosting/introduction
- **Category**: `productivity`
- **Tags**: scheduling,rallly,events,meeting,doodle

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir rallly-main && cd rallly-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/rallly-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/rallly-main/.env.example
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
| `rallly_db` | `postgres:18` | `127.0.0.1:3000:3000` |
| `rallly` | `lukevella/rallly:4.17.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `POSTGRES_DB` | `rallly` | Default: `rallly`. |
| `SERVICE_PASSWORD_64_RALLLY` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_URL_RALLLY` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `REGISTRATION_ENABLED` | `true` | Default: `true`. |
| `INITIAL_ADMIN_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |
| `ALLOWED_EMAILS` | ``(empty)`` | Required configuration value (set before starting). |
| `SUPPORT_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_SECURE` | `false` | Default: `false`. |
| `SMTP_USER` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_PWD` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_TLS_ENABLED` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
