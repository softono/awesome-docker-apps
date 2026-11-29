# Openpanel

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Open source alternative to Mixpanel and Plausible for product analytics

- **Documentation**: https://openpanel.dev/docs
- **Category**: `analytics`
- **Tags**: analytics, insights, privacy, mixpanel, plausible, google, alternative

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh openpanel
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 openpanel
   ```

2. **Start the service:**
   ```bash
   cd openpanel
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `openpanel-dashboard` | `lindesvard/openpanel-dashboard:2` | `127.0.0.1:3000:3000` |
| `openpanel-api` | `lindesvard/openpanel-api:2` | `-` |
| `openpanel-worker` | `lindesvard/openpanel-worker:2` | `-` |
| `postgres` | `postgres:16-alpine` | `-` |
| `redis` | `redis:7.4-alpine` | `-` |
| `clickhouse` | `clickhouse/clickhouse-server:25.10.2.65` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_OPAPI` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_URL_OPDASHBOARD` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `OPENPANEL_POSTGRES_DB` | `openpanel-db` | Default: `openpanel-db`. |
| `SERVICE_PASSWORD_REDIS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_BASE64_COOKIESECRET` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `OPENPANEL_ALLOW_REGISTRATION` | `false` | Default: `false`. |
| `OPENPANEL_ALLOW_INVITATION` | `false` | Default: `false`. |
| `OPENPANEL_EMAIL_SENDER` | ``(empty)`` | Required configuration value (set before starting). |
| `RESEND_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `DISABLE_BULLBOARD` | `1` | Default: `1`. |

## Included Files

- `clickhouse-config.xml`
- `clickhouse-user-config.xml`
- `init-db.sh`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
