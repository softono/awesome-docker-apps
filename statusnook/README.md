# Statusnook

Effortlessly deploy a status page and start monitoring endpoints in minutes

- **Documentation**: https://statusnook.com
- **Category**: `monitoring`
- **Tags**: go,html,monitoring,sqlite,self,hosted,status,page,htmx,smtp,slack

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh statusnook
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 statusnook
   ```

2. **Start the service:**
   ```bash
   cd statusnook
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `statusnook` | `goksan/statusnook` | `127.0.0.1:8000:8000` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
