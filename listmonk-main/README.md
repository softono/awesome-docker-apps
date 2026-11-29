# Listmonk

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Self-hosted newsletter and mailing list manager

- **Documentation**: https://listmonk.app/
- **Category**: `email`
- **Tags**: newsletter, mailing list, self-hosted, open source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh listmonk
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 listmonk
   ```

2. **Start the service:**
   ```bash
   cd listmonk
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `listmonk` | `listmonk/listmonk:v6.2.0` | `127.0.0.1:9000:9000` |
| `listmonk-initial-database-setup` | `listmonk/listmonk:v6.2.0` | `-` |
| `postgres` | `postgres:18-alpine` | `-` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
