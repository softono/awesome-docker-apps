# Hoppscotch

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

The Open Source API Development Platform

- **Documentation**: https://docs.hoppscotch.io
- **Category**: `devtools`
- **Tags**: api, development, platform

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh hoppscotch
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 hoppscotch
   ```

2. **Start the service:**
   ```bash
   cd hoppscotch
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `backend` | `hoppscotch/hoppscotch:2026.10.1` | `127.0.0.1:80:80` |
| `hoppscotch-db` | `postgres:15` | `-` |
| `db-migration` | `hoppscotch/hoppscotch:2026.10.1` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `VITE_ALLOWED_AUTH_PROVIDERS` | `GOOGLE,GITHUB,MICROSOFT,EMAIL` | Default: `GOOGLE,GITHUB,MICROSOFT,EMAIL`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `hoppscotch` | Default: `hoppscotch`. |
| `SERVICE_BASE64_DATAENCRYPTIONKEY` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_URL_HOPPSCOTCH` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `MAILER_USE_CUSTOM_CONFIGS` | `true` | Default: `true`. |
| `SERVICE_FQDN_HOPPSCOTCH` | `localhost` | Domain/hostname for the service. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
