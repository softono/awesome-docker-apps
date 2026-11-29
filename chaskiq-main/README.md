# Chaskiq

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Chaskiq is an messaging platform for marketing, support & sales

- **Documentation**: https://chaskiq.io
- **Category**: `helpdesk`
- **Tags**: chaskiq,messaging,chat,marketing,support,sales,open,source,rails,redis,postgresql,sidekiq

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir chaskiq-main && cd chaskiq-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/chaskiq-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/chaskiq-main/.env.example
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
| `chaskiq` | `chaskiq/chaskiq:latest` | `127.0.0.1:3000:3000` |
| `sidekiq` | `chaskiq/chaskiq:latest` | `-` |
| `postgresql` | `postgres:14-alpine` | `-` |
| `redis` | `redis:6-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `POSTGRES_DB` | `chaskiq` | Default: `chaskiq`. |
| `SERVICE_URL_CHASKIQ` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_FQDN_CHASKIQ` | `localhost` | Domain/hostname for the service. |
| `AWS_ACCESS_KEY_ID` | ``(empty)`` | Optional configuration value. |
| `AWS_SECRET_ACCESS_KEY` | ``(empty)`` | Optional configuration value. |
| `AWS_S3_BUCKET` | ``(empty)`` | Optional configuration value. |
| `AWS_S3_REGION` | ``(empty)`` | Optional configuration value. |
| `ADMIN_EMAIL` | `admin@example` | Default: `admin@example`. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `DEFAULT_SENDER_EMAIL` | `admin@example` | Default: `admin@example`. |
| `ACTIVE_STORAGE_SERVICE` | `local` | Default: `local`. |
| `SMTP_DELIVERY_METHOD` | ``(empty)`` | Optional configuration value. |
| `SMTP_ADDRESS` | ``(empty)`` | Optional configuration value. |
| `SMTP_USERNAME` | ``(empty)`` | Optional configuration value. |
| `SMTP_PASSWORD` | ``(empty)`` | Optional configuration value. |
| `CHASKIQ_APPSTORE_TOKEN` | ``(empty)`` | Optional configuration value. |

## Included Files

- `entrypoint.sh`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
