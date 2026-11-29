# Sure

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

An all-in-one personal finance platform.

- **Documentation**: https://github.com/we-promise/sure
- **Category**: `finance`
- **Tags**: budgeting,budget,money,expenses,income

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh sure
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 sure
   ```

2. **Start the service:**
   ```bash
   cd sure
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `web` | `ghcr.io/we-promise/sure:0.7.6-hotfix.1` | `127.0.0.1:3000:3000` |
| `worker` | `ghcr.io/we-promise/sure:0.7.6-hotfix.1` | `-` |
| `postgresql` | `postgres:16-alpine` | `-` |
| `valkey` | `valkey/valkey:8-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRESQL` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRESQL_DATABASE` | `sure` | Default: `sure`. |
| `ONBOARDING_STATE` | `open` | Default: `open`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
