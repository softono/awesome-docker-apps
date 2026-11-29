# Swetrix

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Privacy-friendly and cookieless European web analytics alternative to Google Analytics.

- **Documentation**: https://docs.swetrix.com/selfhosting/how-to
- **Category**: `analytics`
- **Tags**: analytics,privacy,monitoring,open-source,clickhouse,redis

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh swetrix
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 swetrix
   ```

2. **Start the service:**
   ```bash
   cd swetrix
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `nginx-proxy` | `nginx:1.31.8-alpine` | `127.0.0.1:80:80` |
| `swetrix` | `swetrix/swetrix-fe:v5.5.4` | `-` |
| `swetrix-api` | `swetrix/swetrix-api:v5.5.4` | `-` |
| `redis` | `redis:8.10-alpine` | `-` |
| `clickhouse` | `clickhouse/clickhouse-server:26.8.36.3-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_SWETRIX` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `DISABLE_REGISTRATION` | `false` | Default: `false`. |
| `IP_GEOLOCATION_DB_PATH` | ``(empty)`` | Optional configuration value. |
| `DEBUG_MODE` | `false` | Default: `false`. |
| `CLIENT_IP_HEADER` | `x-forwarded-for` | Default: `x-forwarded-for`. |
| `SMTP_HOST` | ``(empty)`` | Optional configuration value. |
| `SMTP_PORT` | ``(empty)`` | Optional configuration value. |
| `SMTP_USER` | ``(empty)`` | Optional configuration value. |
| `SMTP_PASSWORD` | ``(empty)`` | Optional configuration value. |
| `FROM_EMAIL` | ``(empty)`` | Optional configuration value. |
| `SMTP_MOCK` | `false` | Default: `false`. |
| `OIDC_ENABLED` | `false` | Default: `false`. |
| `OIDC_ONLY_AUTH` | `false` | Default: `false`. |
| `OIDC_DISCOVERY_URL` | ``(empty)`` | Optional configuration value. |
| `OIDC_CLIENT_ID` | ``(empty)`` | Optional configuration value. |
| `OIDC_CLIENT_SECRET` | ``(empty)`` | Optional configuration value. |
| `CLICKHOUSE_USER` | `default` | Default: `default`. |
| `CLICKHOUSE_DATABASE` | `analytics` | Default: `analytics`. |
| `REDIS_PORT` | `6379` | Default: `6379`. |
| `REDIS_USER` | `default` | Default: `default`. |

## Included Files

- `nginx/default.conf`
- `disable-user-logging.xml`
- `reduce-logs.xml`
- `preserve-ram-config.xml`
- `preserve-ram-user.xml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
