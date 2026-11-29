# Dbx

Lightweight database client supporting more than 90 databases.

- **Documentation**: https://dbxio.com/en/docs/getting-started
- **Category**: `database`
- **Tags**: database,sql,client,management,development

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh dbx
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 dbx
   ```

2. **Start the service:**
   ```bash
   cd dbx
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `dbx` | `t8y2/dbx:${DBX_VERSION:-0.6.75}` | `127.0.0.1:4224:4224` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `DBX_VERSION` | `0.6.75` | Default: `0.6.75`. |
| `SERVICE_PASSWORD_DBX` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
