# Observium

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Observium is a comprehensive network monitoring platform designed to deliver powerful monitoring capabilities, combined with an elegant and intuitive user interface.

- **Documentation**: https://docs.observium.org/
- **Category**: `monitoring`
- **Tags**: networking, monitoring

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh observium
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 observium
   ```

2. **Start the service:**
   ```bash
   cd observium
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `observium` | `mbixtech/observium:24.12.13800` | `127.0.0.1:80:80` |
| `mariadb` | `mariadb:12.3.3` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_OBSERVIUM` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `SERVICE_PASSWORD_OBSERVIUMADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_OBSERVIUMADMIN` | `admin` | Default username. |
| `OBSERVIUM_DB_NAME` | `observium-db` | Default: `observium-db`. |
| `SERVICE_PASSWORD_MARIADB` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_MARIADB` | `mariadb` | Username for mariadb. |
| `SERVICE_PASSWORD_MARIADBROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MARIADB_DATABASE` | `observium-db` | Default: `observium-db`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
