# Limesurvey

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Simple, quick and anonymous online survey tool that's bursting with juicy insights.

- **Documentation**: https://www.limesurvey.org/manual/
- **Category**: `productivity`
- **Tags**: online survey, forms, no code, open source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh limesurvey
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 limesurvey
   ```

2. **Start the service:**
   ```bash
   cd limesurvey
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `limesurvey` | `adamzammit/limesurvey:7.10.0` | `127.0.0.1:80:80` |
| `mariadb` | `mariadb:11` | `-` |
| `redis` | `redis:7-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `MYSQL_DATABASE` | `limesurvey-db` | Default: `limesurvey-db`. |
| `LIMESURVEY_ADMIN_USER` | `admin` | Default: `admin`. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `LIMESURVEY_ADMIN_NAME` | `Admin` | Default: `Admin`. |
| `LIMESURVEY_ADMIN_EMAIL` | `admin@example.com` | Default: `admin@example.com`. |
| `LIMESURVEY_FROM_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |
| `LIMESURVEY_SMTP_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `LIMESURVEY_SMTP_USER` | ``(empty)`` | Required configuration value (set before starting). |
| `LIMESURVEY_SMTP_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `LIMESURVEY_SMTP_SSL` | ``(empty)`` | Required configuration value (set before starting). |
| `TZ` | `America/Jamaica` | Default: `America/Jamaica`. |
| `SERVICE_PASSWORD_MYSQLROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
