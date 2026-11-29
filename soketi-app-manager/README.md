# Soketi App Manager

Manage soketi websocket server and apps with ease.

- **Documentation**: https://github.com/rahulhaque/soketi-app-manager-filament
- **Category**: `devtools`
- **Tags**: soketi,websockets,app-manager,dashboard

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh soketi-app-manager
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 soketi-app-manager
   ```

2. **Start the service:**
   ```bash
   cd soketi-app-manager
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `soketi-app-manager` | `ghcr.io/rahulhaque/soketi-app-manager-filament-alpine:1.1.8` | `127.0.0.1:8080:8080` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `AUTORUN_LARAVEL_MIGRATION` | `true` | Default: `true`. |
| `APP_DEBUG` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
