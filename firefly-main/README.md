# Firefly

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

A personal finances manager that can help you save money.

- **Documentation**: https://firefly-iii.org
- **Category**: `finance`
- **Tags**: finance, money, personal, manager

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh firefly
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 firefly
   ```

2. **Start the service:**
   ```bash
   cd firefly
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `firefly` | `fireflyiii/core:version-6.7.9` | `127.0.0.1:8080:8080` |
| `mysql` | `mariadb:12` | `-` |
| `cron` | `alpine:3.24.4` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `MYSQL_DATABASE` | `firefly` | Default: `firefly`. |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_MYSQLROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Included Files

- `entrypoint.sh`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
