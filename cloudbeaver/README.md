# Cloudbeaver

CloudBeaver is a lightweight web application designed for comprehensive data management.

- **Documentation**: https://dbeaver.com/docs/cloudbeaver/
- **Category**: `devtools`
- **Tags**: dbeaver, data management, data, database, mysql, postgres, sqlite, sql, mongodb

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh cloudbeaver
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 cloudbeaver
   ```

2. **Start the service:**
   ```bash
   cd cloudbeaver
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `cloudbeaver` | `dbeaver/cloudbeaver:26` | `127.0.0.1:8978:8978` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
