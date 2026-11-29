# Getoutline

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis`, `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Your team’s knowledge base

- **Documentation**: https://docs.getoutline.com/s/hosting/doc/hosting-outline-nipGaCRBDu
- **Category**: `productivity`
- **Tags**: knowledge base, documentation

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir getoutline-main && cd getoutline-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/getoutline-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/getoutline-main/.env.example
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
| `outline` | `docker.getoutline.com/outlinewiki/outline:1.13.0` | `127.0.0.1:3000:3000` |
| `redis` | `redis:8.10.3-alpine` | `-` |
| `postgres` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_HEX_64_OUTLINE` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `SERVICE_PASSWORD_64_OUTLINE` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_64_POSTGRES` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `POSTGRES_DATABASE` | `outline` | Default: `outline`. |
| `SERVICE_PASSWORD_64_REDIS` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_URL_OUTLINE` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `OUTLINE_PORT` | `3000` | Default: `3000`. |
| `FILE_STORAGE` | `local` | Default: `local`. |
| `FILE_STORAGE_LOCAL_ROOT_DIR` | `/var/lib/outline/data` | Default: `/var/lib/outline/data`. |
| `FILE_STORAGE_UPLOAD_MAX_SIZE` | `2000` | Default: `2000`. |
| `FILE_STORAGE_IMPORT_MAX_SIZE` | `100` | Default: `100`. |
| `FILE_STORAGE_WORKSPACE_IMPORT_MAX_SIZE` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_ACCESS_KEY_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_SECRET_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_REGION` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_S3_ACCELERATE_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_S3_UPLOAD_BUCKET_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_S3_UPLOAD_BUCKET_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_S3_FORCE_PATH_STYLE` | `true` | Default: `true`. |
| `AWS_S3_ACL` | `private` | Default: `private`. |
| `SLACK_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `SLACK_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `GOOGLE_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `GOOGLE_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `AZURE_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `AZURE_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `AZURE_RESOURCE_APP_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `OIDC_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `OIDC_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `OIDC_AUTH_URI` | ``(empty)`` | Required configuration value (set before starting). |
| `OIDC_TOKEN_URI` | ``(empty)`` | Required configuration value (set before starting). |
| `OIDC_USERINFO_URI` | ``(empty)`` | Required configuration value (set before starting). |
| `OIDC_LOGOUT_URI` | ``(empty)`` | Required configuration value (set before starting). |
| `OIDC_USERNAME_CLAIM` | ``(empty)`` | Required configuration value (set before starting). |
| `OIDC_DISPLAY_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `OIDC_SCOPES` | ``(empty)`` | Required configuration value (set before starting). |
| `GITHUB_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `GITHUB_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `GITHUB_APP_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `GITHUB_APP_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `GITHUB_APP_PRIVATE_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `DISCORD_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `DISCORD_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `DISCORD_SERVER_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `DISCORD_SERVER_ROLES` | ``(empty)`` | Required configuration value (set before starting). |
| `PGSSLMODE` | `disable` | Default: `disable`. |
| `FORCE_HTTPS` | `true` | Default: `true`. |
| `SMTP_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_FROM_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_REPLY_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_TLS_CIPHERS` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_SECURE` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_NAME` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
