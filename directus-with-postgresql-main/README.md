# Directus With Postgresql

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Directus wraps databases with a dynamic API, and provides an intuitive app for managing its content.

- **Documentation**: https://directus.io
- **Category**: `cms`
- **Tags**: directus, cms, database, sql

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh directus-with-postgresql
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 directus-with-postgresql
   ```

2. **Start the service:**
   ```bash
   cd directus-with-postgresql
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `directus` | `directus/directus:12` | `127.0.0.1:8055:8055` |
| `postgresql` | `postgis/postgis:16-3.4-alpine` | `-` |
| `redis` | `redis:7-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `ADMIN_EMAIL` | `admin@example.com` | Default: `admin@example.com`. |
| `POSTGRESQL_DATABASE` | `directus` | Default: `directus`. |
| `IP_TRUST_PROXY` | `true` | Default: `true`. |
| `CORS_ENABLED` | `true` | Default: `true`. |
| `CORS_ORIGIN` | ``(empty)`` | Required configuration value (set before starting). |
| `CORS_METHODS` | `GET,POST,PATCH,DELETE,OPTIONS` | Default: `GET,POST,PATCH,DELETE,OPTIONS`. |
| `CORS_ALLOWED_HEADERS` | `Content-Type,Authorization` | Default: `Content-Type,Authorization`. |
| `CORS_CREDENTIALS` | `true` | Default: `true`. |
| `SERVICE_USER_POSTGRESQL` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
