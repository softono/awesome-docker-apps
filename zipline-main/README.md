# Zipline

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

A ShareX/file upload server that is easy to use, packed with features, and with an easy setup!

- **Documentation**: https://zipline.diced.sh/docs/config
- **Category**: `media`
- **Tags**: zipline,file-sharing,upload,sharing

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh zipline
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 zipline
   ```

2. **Start the service:**
   ```bash
   cd zipline
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `zipline` | `ghcr.io/diced/zipline:4.8.3` | `127.0.0.1:3000:3000` |
| `postgres` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `CORE_RETURN_HTTPS` | `false` | Default: `false`. |
| `SERVICE_PASSWORD_64_ZIPLINE` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `zipline-db` | Default: `zipline-db`. |
| `CORE_LOGGER` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
