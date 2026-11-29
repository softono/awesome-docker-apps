# Weblate

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Weblate is a libre software web-based continuous localization system.

- **Documentation**: https://weblate.org
- **Category**: `productivity`
- **Tags**: localization, translation, web, web-based, continuous, libre, software

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh weblate
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 weblate
   ```

2. **Start the service:**
   ```bash
   cd weblate
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `weblate` | `weblate/weblate:2026.11.2.0` | `127.0.0.1:8080:8080` |
| `postgresql` | `postgres:18-alpine` | `-` |
| `redis` | `valkey/valkey:9-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `WEBLATE_ADMIN_NAME` | `Admin` | Default: `Admin`. |
| `WEBLATE_ADMIN_EMAIL` | `admin@example.com` | Default: `admin@example.com`. |
| `WEBLATE_SERVER_EMAIL` | `admin@example.com` | Default: `admin@example.com`. |
| `WEBLATE_DEFAULT_FROM_EMAIL` | `admin@example.com` | Default: `admin@example.com`. |
| `WEBLATE_EMAIL_HOST` | `localhost` | Default: `localhost`. |
| `WEBLATE_EMAIL_PORT` | `587` | Default: `587`. |
| `WEBLATE_EMAIL_HOST_USER` | ``(empty)`` | Required configuration value (set before starting). |
| `WEBLATE_EMAIL_HOST_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `WEBLATE_EMAIL_USE_TLS` | `true` | Default: `true`. |
| `WEBLATE_EMAIL_USE_SSL` | `false` | Default: `false`. |
| `POSTGRES_DB` | `weblate` | Default: `weblate`. |
| `SERVICE_PASSWORD_REDIS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
