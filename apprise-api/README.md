# Apprise Api

Push Notifications API

- **Documentation**: https://docs.linuxserver.io/images/docker-apprise-api/
- **Category**: `automation`
- **Tags**: api, apprise

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh apprise-api
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 apprise-api
   ```

2. **Start the service:**
   ```bash
   cd apprise-api
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `apprise-api` | `linuxserver/apprise-api:2.1.0` | `127.0.0.1:8000:8000` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
