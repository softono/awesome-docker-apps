# Pocket Id With Postgresql

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

A simple and secure OIDC provider with passkey authentication

- **Documentation**: https://pocket-id.org/docs/setup/installation
- **Category**: `auth`
- **Tags**: identity,oidc,oauth,passkey,webauthn,authentication,sso,openid,postgresql

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh pocket-id-with-postgresql
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 pocket-id-with-postgresql
   ```

2. **Start the service:**
   ```bash
   cd pocket-id-with-postgresql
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
