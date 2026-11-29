# Maybe

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Maybe, the OS for your personal finances.

- **Documentation**: https://github.com/maybe-finance/maybe
- **Category**: `productivity`
- **Tags**: finances,wallets,coins,stocks,investments,open,source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh maybe
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 maybe
   ```

2. **Start the service:**
   ```bash
   cd maybe
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `maybe` | `ghcr.io/maybe-finance/maybe:0.6.0` | `127.0.0.1:3000:3000` |
| `worker` | `ghcr.io/maybe-finance/maybe:0.6.0` | `-` |
| `postgres` | `postgres:16-alpine` | `-` |
| `redis` | `redis:8-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `RAILS_FORCE_SSL` | `false` | Default: `false`. |
| `RAILS_ASSUME_SSL` | `false` | Default: `false`. |
| `GOOD_JOB_EXECUTION_MODE` | `async` | Default: `async`. |
| `SERVICE_BASE64_64_SECRETKEYBASE` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `POSTGRES_DB` | `maybe-db` | Default: `maybe-db`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_REDIS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `OPENAI_ACCESS_TOKEN` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
