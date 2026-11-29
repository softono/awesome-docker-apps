# Superset With Postgresql

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Modern data exploration and visualization platform (unofficial community docker image)

- **Documentation**: https://github.com/amancevice/docker-superset
- **Category**: `analytics`
- **Tags**: analytics,bi,dashboard,database,sql,unofficial

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh superset-with-postgresql
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 superset-with-postgresql
   ```

2. **Start the service:**
   ```bash
   cd superset-with-postgresql
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `superset` | `amancevice/superset:6.1.0` | `127.0.0.1:8088:8088` |
| `postgres` | `postgres:18` | `-` |
| `redis` | `redis:8` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_BASE64_64_SUPERSETSECRETKEY` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `MAPBOX_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `superset-db` | Default: `superset-db`. |
| `SERVICE_PASSWORD_REDIS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Included Files

- `superset/superset_config.py`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
