# Plausible

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

"Plausible Analytics is a simple, open-source, lightweight (< 1 KB) and privacy-friendly web analytics alternative to Google Analytics."

- **Documentation**: https://plausible.io/docs/self-hosting
- **Category**: `analytics`
- **Tags**: analytics, privacy, google, alternative

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh plausible
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 plausible
   ```

2. **Start the service:**
   ```bash
   cd plausible
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `plausible` | `ghcr.io/plausible/community-edition:v3.2.1` | `127.0.0.1:8000:8000` |
| `plausible-db` | `postgres:16-alpine` | `-` |
| `plausible-events-db` | `clickhouse/clickhouse-server:24.12-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `plausible-db` | Default: `plausible-db`. |
| `SERVICE_URL_PLAUSIBLE` | `http://127.0.0.1:8000` | Public/local URL for the service. |
| `SERVICE_BASE64_64_PLAUSIBLE` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `SERVICE_REALBASE64_32_TOTP` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `GOOGLE_CLIENT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `GOOGLE_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `MAILER_ADAPTER` | `Bamboo.LocalAdapter` | Default: `Bamboo.LocalAdapter`. |
| `MAILER_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |
| `MAILER_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_HOST_ADDR` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_HOST_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_USER_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_USER_PWD` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_HOST_SSL_ENABLED` | ``(empty)`` | Required configuration value (set before starting). |

## Included Files

- `clickhouse/clickhouse-config.xml`
- `clickhouse/clickhouse-ipv4-only.xml`
- `clickhouse/clickhouse-low-resources.xml`
- `clickhouse/clickhouse-user-config.xml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
