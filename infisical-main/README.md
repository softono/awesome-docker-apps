# Infisical

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis`, `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Infisical is the open source secret management platform that developers use to centralize their application configuration and secrets like API keys and database credentials.

- **Documentation**: https://infisical.com/docs/documentation/getting-started/introduction
- **Category**: `security`
- **Tags**: security, environment, secrets, infisical, database, configuration, secret, api, keys, auth, encryption

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir infisical-main && cd infisical-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/infisical-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/infisical-main/.env.example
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
| `backend` | `infisical/infisical:v0.167.10` | `127.0.0.1:8080:8080` |
| `redis` | `redis:7` | `-` |
| `db` | `postgres:14-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_BACKEND_8080` | `http://127.0.0.1:8080` | Public/local URL for the service. |
| `NODE_ENV` | `production` | Default: `production`. |
| `SERVICE_PASSWORD_ENCRYPTIONKEY` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_REALBASE64_64_AUTHSECRET` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `SMTP_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_FROM_ADDRESS` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_FROM_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `INF_APP_CONNECTION_GITHUB_APP_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `INF_APP_CONNECTION_GITHUB_APP_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `INF_APP_CONNECTION_GITHUB_APP_SLUG` | ``(empty)`` | Required configuration value (set before starting). |
| `INF_APP_CONNECTION_GITHUB_APP_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `INF_APP_CONNECTION_GITHUB_APP_PRIVATE_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `infisical` | Default: `infisical`. |
| `ALLOW_EMPTY_PASSWORD` | `yes` | Default: `yes`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
