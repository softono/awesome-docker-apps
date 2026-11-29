# Windmill

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Windmill is a developer platform to build production-grade multi-steps automations and internal apps.

- **Documentation**: https://www.windmill.dev/docs/
- **Category**: `automation`
- **Tags**: windmill,workflow,automation,developer,platform

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh windmill
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 windmill
   ```

2. **Start the service:**
   ```bash
   cd windmill
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `db` | `postgres:18` | `127.0.0.1:8000:8000` |
| `windmill-server` | `ghcr.io/windmill-labs/windmill:1.875.0` | `-` |
| `windmill-worker-1` | `ghcr.io/windmill-labs/windmill:1.875.0` | `-` |
| `windmill-worker-2` | `ghcr.io/windmill-labs/windmill:1.875.0` | `-` |
| `windmill-worker-3` | `ghcr.io/windmill-labs/windmill:1.875.0` | `-` |
| `windmill-worker-native` | `ghcr.io/windmill-labs/windmill:1.875.0` | `-` |
| `lsp` | `ghcr.io/windmill-labs/windmill-lsp:1.603.4` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `POSTGRES_DB` | `windmill-db` | Default: `windmill-db`. |
| `SERVICE_URL_WINDMILL` | `http://127.0.0.1:8000` | Public/local URL for the service. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
