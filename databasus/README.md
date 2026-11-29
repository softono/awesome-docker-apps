# Databasus

Databasus is a free, open source and self-hosted tool to backup PostgreSQL, MySQL, and MongoDB.

- **Documentation**: https://databasus.com/installation
- **Category**: `devtools`
- **Tags**: postgres,mysql,mongo,backup

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh databasus
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 databasus
   ```

2. **Start the service:**
   ```bash
   cd databasus
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `databasus` | `databasus/databasus:v3.70.1` | `127.0.0.1:4005:4005` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
