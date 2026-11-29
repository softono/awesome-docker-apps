# Pocketbase

Open Source backend for your next SaaS and Mobile app in 1 file

- **Documentation**: https://pocketbase.io/docs/
- **Category**: `backend`
- **Tags**: pocketbase,backend,saas,mobile,api

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh pocketbase
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 pocketbase
   ```

2. **Start the service:**
   ```bash
   cd pocketbase
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `pocketbase` | `ghcr.io/coollabsio/pocketbase:0.42.2` | `127.0.0.1:8080:8080` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
