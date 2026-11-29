# Sequin

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

The fastest Postgres change data capture

- **Documentation**: https://sequinstream.com/docs/
- **Category**: `analytics`
- **Tags**: postgres, sync, data

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh sequin
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 sequin
   ```

2. **Start the service:**
   ```bash
   cd sequin
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `sequin` | `sequin/sequin:v0.14.6` | `127.0.0.1:7376:7376` |
| `postgres` | `postgres:16` | `-` |
| `redis` | `redis:7` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_FQDN_SEQUIN` | `localhost` | Domain/hostname for the service. |
| `POSTGRES_DB` | `sequin-db` | Default: `sequin-db`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_REALBASE64_64_SECRETKEY` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `SERVICE_REALBASE64_VAULTKEY` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `FEATURE_ACCOUNT_SELF_SIGNUP` | `false` | Default: `false`. |
| `SEQUIN_TELEMETRY_DISABLED` | `false` | Default: `false`. |
| `CRASH_REPORTING_DISABLED` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
