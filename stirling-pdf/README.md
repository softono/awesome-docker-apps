# Stirling Pdf

Stirling is a powerful web based PDF manipulation tool

- **Documentation**: https://github.com/Stirling-Tools/Stirling-PDF
- **Category**: `productivity`
- **Tags**: pdf, manipulation, web, tool

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh stirling-pdf
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 stirling-pdf
   ```

2. **Start the service:**
   ```bash
   cd stirling-pdf
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `stirling-pdf` | `stirlingtools/stirling-pdf:3.3.0` | `127.0.0.1:8080:8080` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
