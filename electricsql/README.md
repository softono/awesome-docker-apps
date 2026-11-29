# Electricsql

Sync shape-based subsets of your Postgres data over HTTP.

- **Documentation**: https://electric-sql.com/docs/guides/deployment
- **Category**: `backend`
- **Tags**: electric,electricsql,realtime,sync,postgresql

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh electricsql
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 electricsql
   ```

2. **Start the service:**
   ```bash
   cd electricsql
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `electric` | `electricsql/electric:1.8.1` | `127.0.0.1:3000:3000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `DATABASE_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_PASSWORD_64_ELECTRIC` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `ELECTRIC_USAGE_REPORTING` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
