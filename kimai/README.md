# Kimai

Open source time-tracking app.

- **Documentation**: https://www.kimai.org/
- **Category**: `productivity`
- **Tags**: time-tracking, open-source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh kimai
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 kimai
   ```

2. **Start the service:**
   ```bash
   cd kimai
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `mysql` | `mysql:8` | `127.0.0.1:8001:8001` |
| `kimai` | `kimai/kimai2:2.72.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `MYSQL_DATABASE` | `kimai` | Default: `kimai`. |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_ROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_APPSECRET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MAILER_FROM` | `kimai@example.com` | Default: `kimai@example.com`. |
| `MAILER_URL` | `null://null` | Default: `null://null`. |
| `ADMINMAIL` | `admin@kimai.local` | Default: `admin@kimai.local`. |
| `SERVICE_PASSWORD_ADMINPASS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `TRUSTED_HOSTS` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
