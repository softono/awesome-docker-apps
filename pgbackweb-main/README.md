# Pgbackweb

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Effortless PostgreSQL backups with a user-friendly web interface!

- **Documentation**: https://github.com/eduardolat/pgbackweb
- **Category**: `devtools`
- **Tags**: backup, postgresql, web-interface

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh pgbackweb
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 pgbackweb
   ```

2. **Start the service:**
   ```bash
   cd pgbackweb
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `pgbackweb` | `eduardolat/pgbackweb:0.5.2` | `127.0.0.1:8085:8085` |
| `postgres` | `postgres:18` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_64_PGBACKWEB` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `pgbackweb-db` | Default: `pgbackweb-db`. |
| `TIME_ZONE` | `UTC` | Default: `UTC`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
