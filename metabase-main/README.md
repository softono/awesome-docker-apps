# Metabase

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Fast analytics with the friendly UX and integrated tooling to let your company explore data on their own.

- **Documentation**: https://www.metabase.com
- **Category**: `analytics`
- **Tags**: analytics,bi,business,intelligence

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh metabase
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 metabase
   ```

2. **Start the service:**
   ```bash
   cd metabase
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `metabase` | `metabase/metabase:v0.65.4.4` | `127.0.0.1:3000:3000` |
| `postgresql` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `POSTGRESQL_DATABASE` | `metabase` | Default: `metabase`. |
| `SERVICE_USER_POSTGRESQL` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
