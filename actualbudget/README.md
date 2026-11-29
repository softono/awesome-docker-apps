# Actualbudget

A local-first personal finance app.

- **Documentation**: https://actualbudget.org/docs/install/docker
- **Category**: `finance`
- **Tags**: budgeting,actual,finance,budget,money,expenses,income

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh actualbudget
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 actualbudget
   ```

2. **Start the service:**
   ```bash
   cd actualbudget
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `actual_server` | `actualbudget/actual-server:26.11.0` | `127.0.0.1:5006:5006` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
