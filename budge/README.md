# Budge

A budgeting personal finance app.

- **Documentation**: https://github.com/linuxserver/budge
- **Category**: `finance`
- **Tags**: personal finance, budgeting, expense tracking

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh budge
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 budge
   ```

2. **Start the service:**
   ```bash
   cd budge
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `budge` | `lscr.io/linuxserver/budge:0.0.9` | `127.0.0.1:80:80` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
