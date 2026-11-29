# Web Check

All-in-one OSINT tool for analysing any website

- **Documentation**: https://github.com/lissy93/web-check
- **Category**: `monitoring`
- **Tags**: osint, website, analysis

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh web-check
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 web-check
   ```

2. **Start the service:**
   ```bash
   cd web-check
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `web-check` | `lissy93/web-check:2.4.2` | `127.0.0.1:3000:3000` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
