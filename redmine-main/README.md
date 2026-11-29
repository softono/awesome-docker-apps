# Redmine

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Redmine is a flexible project management web application.

- **Documentation**: https://www.redmine.org/
- **Category**: `productivity`
- **Tags**: redmine,project management

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh redmine
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 redmine
   ```

2. **Start the service:**
   ```bash
   cd redmine
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `redmine` | `redmine:7-alpine` | `127.0.0.1:3000:3000` |
| `postgresql` | `postgres:17-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_64_REDMINE` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_64_POSTGRES` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `POSTGRES_DATABASE` | `redmine-db` | Default: `redmine-db`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
