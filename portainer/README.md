# Portainer

Portainer is a lightweight management UI for Docker

- **Documentation**: https://docs.portainer.io
- **Category**: `devtools`
- **Tags**: docker, management, ui

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh portainer
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 portainer
   ```

2. **Start the service:**
   ```bash
   cd portainer
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `portainer` | `portainer/portainer-ce:2.45.3-alpine` | `127.0.0.1:9000:9000` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
