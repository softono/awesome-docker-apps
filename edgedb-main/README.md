# Edgedb

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

An open-source database designed as a spiritual successor to SQL and the relational paradigm. Powered by the Postgres query engine under the hood.

- **Documentation**: https://www.edgedb.com
- **Category**: `database`
- **Tags**: db, database, sql

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh edgedb
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 edgedb
   ```

2. **Start the service:**
   ```bash
   cd edgedb
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `edgedb` | `edgedb/edgedb:6.2` | `127.0.0.1:5656:5656` |
| `postgresql` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `EDGEDB_SERVER_ADMIN_UI` | `enabled` | Default: `enabled`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `edgedb` | Default: `edgedb`. |
| `EDGEDB_SERVER_SECURITY` | `strict` | Default: `strict`. |
| `SERVICE_PASSWORD_EDGEDB` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
