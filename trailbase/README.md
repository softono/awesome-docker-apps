# Trailbase

A blazingly fast Rust/SQLite/Wasmtime app server with type-safe APIs

- **Documentation**: https://trailbase.io/
- **Category**: `backend`
- **Tags**: trailbase,backend,saas,mobile,api

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh trailbase
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 trailbase
   ```

2. **Start the service:**
   ```bash
   cd trailbase
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `trailbase` | `trailbase/trailbase:0.35.12` | `127.0.0.1:4000:4000` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
