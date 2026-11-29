# Heimdall

Heimdall is a dashboard for managing and organizing your server applications.

- **Documentation**: https://github.com/linuxserver/Heimdall
- **Category**: `productivity`
- **Tags**: dashboard, server, applications, interface

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh heimdall
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 heimdall
   ```

2. **Start the service:**
   ```bash
   cd heimdall
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `heimdall` | `lscr.io/linuxserver/heimdall:2.8.4` | `127.0.0.1:80:80` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
