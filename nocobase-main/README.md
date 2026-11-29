# Nocobase

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

NocoBase is the most extensible AI-powered no-code/low-code platform.

- **Documentation**: https://docs.nocobase.com/
- **Category**: `development`
- **Tags**: nocode, lowcode, database, builder

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh nocobase
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 nocobase
   ```

2. **Start the service:**
   ```bash
   cd nocobase
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `nocobase` | `nocobase/nocobase:2.2.46` | `127.0.0.1:13000:13000` |
| `postgres` | `postgres:17-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_BASE64_64_APPKEY` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `POSTGRES_DB` | `nocobase-db` | Default: `nocobase-db`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
