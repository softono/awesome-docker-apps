# Pocket Id With Postgresql

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

A simple and secure OIDC provider with passkey authentication

- **Documentation**: https://pocket-id.org/docs/setup/installation
- **Category**: `auth`
- **Tags**: identity,oidc,oauth,passkey,webauthn,authentication,sso,openid,postgresql

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir pocket-id-with-postgresql-main && cd pocket-id-with-postgresql-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/pocket-id-with-postgresql-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/pocket-id-with-postgresql-main/.env.example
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
| `pocket-id` | `ghcr.io/pocket-id/pocket-id:v2.19` | `127.0.0.1:1411:1411` |
| `postgresql` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_POCKETID` | `http://127.0.0.1:1411` | Public/local URL for the service. |
| `TRUST_PROXY` | `true` | Default: `true`. |
| `SERVICE_USER_POSTGRESQL` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `pocketid` | Default: `pocketid`. |
| `SERVICE_PASSWORD_64_POCKETID` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `MAXMIND_LICENSE_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_PORT` | `587` | Default: `587`. |
| `SMTP_FROM` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_USER` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_TLS` | `starttls` | Default: `starttls`. |
| `SMTP_SKIP_CERT_VERIFY` | `false` | Default: `false`. |
| `EMAIL_LOGIN_NOTIFICATION_ENABLED` | `false` | Default: `false`. |
| `EMAIL_ONE_TIME_ACCESS_AS_ADMIN_ENABLED` | `false` | Default: `false`. |
| `EMAIL_API_KEY_EXPIRATION_ENABLED` | `false` | Default: `false`. |
| `PUID` | `1000` | Default: `1000`. |
| `PGID` | `1000` | Default: `1000`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
