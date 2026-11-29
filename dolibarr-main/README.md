# Dolibarr

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Dolibarr is a modern software package to manage your organization's activity (contacts, quotes, invoices, orders, stocks, agenda, hr, expense reports, accountancy, ecm, manufacturing, ...).

- **Documentation**: https://www.dolibarr.org/documentation-home.php
- **Category**: `productivity`
- **Tags**: crm,ERP

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh dolibarr
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 dolibarr
   ```

2. **Start the service:**
   ```bash
   cd dolibarr
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `dolibarr` | `dolibarr/dolibarr:24.0.2` | `127.0.0.1:80:80` |
| `mariadb` | `mariadb:13.0.2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `WWW_USER_ID` | `1000` | Default: `1000`. |
| `WWW_GROUP_ID` | `1000` | Default: `1000`. |
| `MYSQL_DATABASE` | `dolibarr-db` | Default: `dolibarr-db`. |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_URL_DOLIBARR` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `SERVICE_USER_DOLIBARR` | `admin` | Default username. |
| `SERVICE_PASSWORD_DOLIBARR` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `DOLI_CRON` | `0` | Default: `0`. |
| `DOLI_INIT_DEMO` | `0` | Default: `0`. |
| `DOLI_COMPANY_NAME` | `MyBigCompany` | Default: `MyBigCompany`. |
| `SERVICE_PASSWORD_ROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
