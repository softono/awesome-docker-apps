# Cockpit

Cockpit is a headless content platform that is lightweight, fast and ready for takeoff.

- **Documentation**: https://getcockpit.com/documentation/
- **Category**: `cms`
- **Tags**: cockpit, headless, cms, database, nosql

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh cockpit
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 cockpit
   ```

2. **Start the service:**
   ```bash
   cd cockpit
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `cockpit` | `cockpithq/cockpit:core-2.14.1` | `127.0.0.1:80:80` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
