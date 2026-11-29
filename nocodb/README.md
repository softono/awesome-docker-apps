# Nocodb

NocoDB is an open source Airtable alternative. Turns any MySQL, PostgreSQL, SQL Server, SQLite & MariaDB into a smart-spreadsheet.

- **Documentation**: https://nocodb.com/
- **Category**: `productivity`
- **Tags**: nocodb,airtable,mysql,postgresql,sqlserver,sqlite,mariadb

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh nocodb
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 nocodb
   ```

2. **Start the service:**
   ```bash
   cd nocodb
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `nocodb` | `nocodb/nocodb:2026.10.1` | `127.0.0.1:8080:8080` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
