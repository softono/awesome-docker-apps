# Traccar

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Traccar is a free and open source modern GPS tracking system.

- **Documentation**: https://www.traccar.org/documentation/
- **Category**: `monitoring`
- **Tags**: traccar,gps,tracking,open,source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh traccar
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 traccar
   ```

2. **Start the service:**
   ```bash
   cd traccar
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `traccar` | `traccar/traccar:6.17.0` | `127.0.0.1:8082:8082` |
| `postgres` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `CONFIG_USE_ENVIRONMENT_VARIABLES` | `true` | Default: `true`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRESQL_DATABASE` | `traccar` | Default: `traccar`. |

## Included Files

- `srv/traccar/conf/traccar.xml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
