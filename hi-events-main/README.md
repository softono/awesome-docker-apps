# Hi Events

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Open-source event management and ticketing platform.

- **Documentation**: https://hi.events/docs
- **Category**: `productivity`
- **Tags**: events, ticketing, tickets, booking, conferences, concerts, event-management, eventbrite

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir hi-events-main && cd hi-events-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/hi-events-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/hi-events-main/.env.example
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
| `hi-events` | `daveearley/hi.events-all-in-one:v2.2.0` | `127.0.0.1:80:80` |
| `postgres` | `postgres:17-alpine` | `-` |
| `redis` | `redis:7-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `VITE_APP_NAME` | `Hi.Events` | Default: `Hi.Events`. |
| `SERVICE_URL_HIEVENTS` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `STRIPE_PUBLIC_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_REALBASE64_APPKEY` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_REALBASE64_JWTSECRET` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `APP_DISABLE_REGISTRATION` | `false` | Default: `false`. |
| `APP_SAAS_MODE_ENABLED` | `false` | Default: `false`. |
| `APP_SAAS_STRIPE_APPLICATION_FEE_PERCENT` | `0` | Default: `0`. |
| `APP_SAAS_STRIPE_APPLICATION_FEE_FIXED` | `0` | Default: `0`. |
| `APP_EMAIL_LOGO_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `APP_EMAIL_LOGO_LINK_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `hi-events` | Default: `hi-events`. |
| `SERVICE_PASSWORD_REDIS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MAIL_MAILER` | `log` | Default: `log`. |
| `MAIL_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_PORT` | `587` | Default: `587`. |
| `MAIL_USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_ENCRYPTION` | `tls` | Default: `tls`. |
| `MAIL_FROM_ADDRESS` | `noreply@example.com` | Default: `noreply@example.com`. |
| `MAIL_FROM_NAME` | `Hi.Events` | Default: `Hi.Events`. |
| `STRIPE_SECRET_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `STRIPE_WEBHOOK_SECRET` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
