# Directus

Directus wraps databases with a dynamic API, and provides an intuitive app for managing its content.

- **Documentation**: https://directus.io
- **Category**: `cms`
- **Tags**: directus, cms, database, sql

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh directus
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 directus
   ```

2. **Start the service:**
   ```bash
   cd directus
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `directus` | `directus/directus:12` | `127.0.0.1:8055:8055` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `ADMIN_EMAIL` | `admin@example.com` | Default: `admin@example.com`. |
| `IP_TRUST_PROXY` | `true` | Default: `true`. |
| `CORS_ENABLED` | `true` | Default: `true`. |
| `CORS_ORIGIN` | ``(empty)`` | Required configuration value (set before starting). |
| `CORS_METHODS` | `GET,POST,PATCH,DELETE,OPTIONS` | Default: `GET,POST,PATCH,DELETE,OPTIONS`. |
| `CORS_ALLOWED_HEADERS` | `Content-Type,Authorization` | Default: `Content-Type,Authorization`. |
| `CORS_CREDENTIALS` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
