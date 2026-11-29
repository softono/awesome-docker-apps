# Bugsink

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Self-hosted Error Tracking.

- **Documentation**: https://www.bugsink.com/docs/
- **Category**: `monitoring`
- **Tags**: python, error-tracking, django, postgresql

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh bugsink
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 bugsink
   ```

2. **Start the service:**
   ```bash
   cd bugsink
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `postgres` | `postgres:17-alpine` | `127.0.0.1:8000:8000` |
| `web` | `bugsink/bugsink:2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `bugsink` | Default: `bugsink`. |
| `BUGSINK_ADMIN_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |
| `SITE_TITLE` | `Bugsink` | Default: `Bugsink`. |
| `TIME_ZONE` | `UTC` | Default: `UTC`. |
| `PHONEHOME` | `False` | Default: `False`. |
| `EMAIL_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `EMAIL_PORT` | `587` | Default: `587`. |
| `EMAIL_HOST_USER` | ``(empty)`` | Required configuration value (set before starting). |
| `EMAIL_HOST_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `EMAIL_USE_TLS` | `True` | Default: `True`. |
| `EMAIL_USE_SSL` | `False` | Default: `False`. |
| `DEFAULT_FROM_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
