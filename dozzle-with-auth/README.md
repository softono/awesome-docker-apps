# Dozzle With Auth

Dozzle is a simple and lightweight web UI for Docker logs.

- **Documentation**: https://dozzle.dev/
- **Category**: `devtools`
- **Tags**: dozzle,docker,logs,web-ui

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh dozzle-with-auth
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 dozzle-with-auth
   ```

2. **Start the service:**
   ```bash
   cd dozzle-with-auth
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `dozzle` | `amir20/dozzle:v11.4.3` | `127.0.0.1:8080:8080` |

## Included Files

- `data/users.yml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
