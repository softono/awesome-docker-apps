# Wikijs

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

The most powerful and extensible open source Wiki software.

- **Documentation**: https://docs.js.wiki
- **Category**: `cms`
- **Tags**: wiki, collaboration, documentation

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh wikijs
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 wikijs
   ```

2. **Start the service:**
   ```bash
   cd wikijs
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `wikijs` | `ghcr.io/requarks/wiki:3` | `127.0.0.1:3000:3000` |
| `postgres` | `postgres:18-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `ADMIN_EMAIL` | `admin@example.com` | Default: `admin@example.com`. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRESQL_DATABASE` | `wiki-db` | Default: `wiki-db`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
