# Litequeen

Lite Queen is an open-source SQLite database management software that runs on your server.

- **Documentation**: https://litequeen.com/
- **Category**: `database`
- **Tags**: sqlite, sqlite-database-management, self-hosted, VPS, database

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh litequeen
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 litequeen
   ```

2. **Start the service:**
   ```bash
   cd litequeen
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `litequeen` | `kivsegrob/lite-queen:latest` | `127.0.0.1:8000:8000` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
