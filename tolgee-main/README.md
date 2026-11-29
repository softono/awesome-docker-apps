# Tolgee

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Tolgee is a localization management platform for developers and translators.

- **Documentation**: https://tolgee.io/
- **Category**: `productivity`
- **Tags**: localization,translation,management,platform

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh tolgee
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 tolgee
   ```

2. **Start the service:**
   ```bash
   cd tolgee
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `tolgee` | `tolgee/tolgee:v3.243.1` | `127.0.0.1:8080:8080` |
| `postgresql` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `POSTGRES_DB` | `tolgee` | Default: `tolgee`. |
| `SERVICE_USER_POSTGRESQL` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRESQL_DATABASE` | `tolgee` | Default: `tolgee`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
