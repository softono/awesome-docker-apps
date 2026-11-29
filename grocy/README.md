# Grocy

Grocy is a web-based household management and grocery list application.

- **Documentation**: https://github.com/grocy/grocy
- **Category**: `productivity`
- **Tags**: groceries, household, management, grocery, shopping

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh grocy
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 grocy
   ```

2. **Start the service:**
   ```bash
   cd grocy
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `grocy` | `lscr.io/linuxserver/grocy:4.7.1` | `127.0.0.1:80:80` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
