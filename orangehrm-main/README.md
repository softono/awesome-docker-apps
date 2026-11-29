# Orangehrm

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

OrangeHRM open source HR management software.

- **Documentation**: https://starterhelp.orangehrm.com/hc/en-us
- **Category**: `productivity`
- **Tags**: HR, HRIS, HRMS, human resource management, OrangeHRM, HR management

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh orangehrm
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 orangehrm
   ```

2. **Start the service:**
   ```bash
   cd orangehrm
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `orangehrm` | `orangehrm/orangehrm:5.9` | `127.0.0.1:80:80` |
| `mariadb` | `mariadb:11` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MYSQL_DATABASE` | `orangehrm-db` | Default: `orangehrm-db`. |
| `SERVICE_PASSWORD_MYSQLROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
