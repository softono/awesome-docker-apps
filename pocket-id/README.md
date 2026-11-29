# Pocket Id

A simple and secure OIDC provider with passkey authentication

- **Documentation**: https://pocket-id.org/docs/setup/installation
- **Category**: `auth`
- **Tags**: identity,oidc,oauth,passkey,webauthn,authentication,sso,openid

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir pocket-id && cd pocket-id
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/pocket-id/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/pocket-id/.env.example
   ```

2. **Configure `.env`:**
   ```bash
   cp .env.example .env
   ```
   Open `.env` and customize domains, ports, or credentials. If the file contains any `generate_random_key:<type>|<length>` placeholders, replace them with your own secure random values (for example using `openssl rand -hex 16`).

3. **Start the service:**
   ```bash
   docker compose up -d
   ```

### Method 2: Clone the Full Repository

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh pocket-id
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 pocket-id
   ```

2. **Start the service:**
   ```bash
   cd pocket-id
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `pocket-id` | `ghcr.io/pocket-id/pocket-id:v2.19` | `127.0.0.1:1411:1411` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_POCKETID` | `http://127.0.0.1:1411` | Public/local URL for the service. |
| `TRUST_PROXY` | `true` | Default: `true`. |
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
