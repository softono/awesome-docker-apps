# Chatwoot

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Delightful customer relationships at scale.

- **Documentation**: https://www.chatwoot.com/docs/self-hosted/
- **Category**: `helpdesk`
- **Tags**: chatwoot,chat,api,open,source,rails,redis,postgresql,sidekiq

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir chatwoot-main && cd chatwoot-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/chatwoot-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/chatwoot-main/.env.example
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
| `chatwoot` | `chatwoot/chatwoot:v4.19.1` | `127.0.0.1:3000:3000` |
| `sidekiq` | `chatwoot/chatwoot:v4.19.1` | `-` |
| `postgres` | `pgvector/pgvector:0.8.7-pg16` | `-` |
| `redis` | `redis:8.10.3-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_CHATWOOT` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `CHATWOOT_DEFAULT_LOCALE` | ``(empty)`` | Required configuration value (set before starting). |
| `FORCE_SSL` | `false` | Default: `false`. |
| `ENABLE_ACCOUNT_SIGNUP` | `false` | Default: `false`. |
| `REDIS_OPENSSL_VERIFY_MODE` | `none` | Default: `none`. |
| `POSTGRES_DB` | `chatwoot` | Default: `chatwoot`. |
| `POSTGRES_HOST` | `postgres` | Default: `postgres`. |
| `RAILS_MAX_THREADS` | `5` | Default: `5`. |
| `NODE_ENV` | `production` | Default: `production`. |
| `RAILS_ENV` | `production` | Default: `production`. |
| `INSTALLATION_ENV` | `docker` | Default: `docker`. |
| `CHATWOOT_MAILER_SENDER_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |
| `CHATWOOT_SMTP_ADDRESS` | ``(empty)`` | Required configuration value (set before starting). |
| `CHATWOOT_SMTP_AUTHENTICATION` | ``(empty)`` | Required configuration value (set before starting). |
| `CHATWOOT_SMTP_DOMAIN` | ``(empty)`` | Required configuration value (set before starting). |
| `CHATWOOT_SMTP_ENABLE_STARTTLS_AUTO` | ``(empty)`` | Required configuration value (set before starting). |
| `CHATWOOT_SMTP_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `CHATWOOT_SMTP_USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `CHATWOOT_SMTP_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `ACTIVE_STORAGE_SERVICE` | `local` | Default: `local`. |
| `SAFE_FETCH_ALLOW_PRIVATE_NETWORK` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
