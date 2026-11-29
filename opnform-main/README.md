# Opnform

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

OpnForm is an open-source form builder that lets you create beautiful forms and share them anywhere. It's super fast, you don't need to know how to code

- **Documentation**: https://docs.opnform.com/introduction
- **Category**: `productivity`
- **Tags**: opnform, form, survey, cloud, open-source, self-hosted, docker, no-code, embeddable

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir opnform-main && cd opnform-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/opnform-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/opnform-main/.env.example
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
| `opnform-api` | `jhumanj/opnform-api:2.8.4` | `127.0.0.1:80:80` |
| `api-worker` | `jhumanj/opnform-api:2.8.4` | `-` |
| `api-scheduler` | `jhumanj/opnform-api:2.8.4` | `-` |
| `opnform-ui` | `jhumanj/opnform-client:2.8.4` | `-` |
| `postgresql` | `postgres:18` | `-` |
| `redis` | `redis:7` | `-` |
| `nginx` | `nginx:1.31.8` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_BASE64_APIKEY` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `APP_DEBUG` | `false` | Default: `false`. |
| `SERVICE_URL_NGINX` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `LOG_LEVEL` | `debug` | Default: `debug`. |
| `FILESYSTEM_DRIVER` | `local` | Default: `local`. |
| `MAIL_MAILER` | `log` | Default: `log`. |
| `MAIL_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_USERNAME` | `your@email.com` | Default: `your@email.com`. |
| `MAIL_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_ENCRYPTION` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_FROM_ADDRESS` | `your@email.com` | Default: `your@email.com`. |
| `MAIL_FROM_NAME` | `OpnForm` | Default: `OpnForm`. |
| `AWS_ACCESS_KEY_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_SECRET_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_DEFAULT_REGION` | `us-east-1` | Default: `us-east-1`. |
| `AWS_BUCKET` | ``(empty)`` | Required configuration value (set before starting). |
| `OPEN_AI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `TELEGRAM_BOT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `TELEGRAM_BOT_TOKEN` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_PASSWORD_64_REDIS` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `POSTGRESQL_DATABASE` | `opnform` | Default: `opnform`. |
| `SERVICE_USER_POSTGRESQL` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_FRONTAPISECRET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `PUBLIC_UPLOADS_RATE_LIMIT_PER_MINUTE` | `30` | Default: `30`. |
| `PUBLIC_UPLOADS_RATE_LIMIT_PER_HOUR` | `300` | Default: `300`. |
| `JWT_TTL` | `1440` | Default: `1440`. |
| `SERVICE_PASSWORD_JWTSECRET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `JWT_SKIP_IP_UA_VALIDATION` | `false` | Default: `false`. |
| `H_CAPTCHA_SITE_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `H_CAPTCHA_SECRET_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `RE_CAPTCHA_SITE_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `RE_CAPTCHA_SECRET_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SHOW_OFFICIAL_TEMPLATES` | `true` | Default: `true`. |
| `NUXT_PUBLIC_LICENSE_API_ENDPOINT` | `https://api.opnform.com` | Default: `https://api.opnform.com`. |

## Included Files

- `nginx/nginx.conf`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
