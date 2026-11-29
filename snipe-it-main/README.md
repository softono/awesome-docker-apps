# Snipe It

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Snipe-IT is an open-source asset management platform built for IT departments.

- **Documentation**: https://snipe-it.readme.io/docs/introduction
- **Category**: `productivity`
- **Tags**: inventory, open-source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh snipe-it
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 snipe-it
   ```

2. **Start the service:**
   ```bash
   cd snipe-it
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `app` | `snipe/snipe-it:v8.8.3` | `127.0.0.1:80:80` |
| `mariadb` | `mariadb:11.8` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_REALBASE64_32_APPKEY` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_URL_SNIPEIT` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `APP_TIMEZONE` | `UTC` | Default: `UTC`. |
| `APP_LOCALE` | `en-US` | Default: `en-US`. |
| `MYSQL_DATABASE` | `snipeit` | Default: `snipeit`. |
| `SERVICE_USER_MARIADB` | `mariadb` | Username for mariadb. |
| `SERVICE_PASSWORD_MARIADB` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MAIL_MAILER` | `smtp` | Default: `smtp`. |
| `MAIL_HOST` | `null` | Default: `null`. |
| `MAIL_PORT` | `1025` | Default: `1025`. |
| `MAIL_USERNAME` | `null` | Default: `null`. |
| `MAIL_PASSWORD` | `null` | Default: `null`. |
| `MAIL_FROM_ADDR` | `you@example.com` | Default: `you@example.com`. |
| `MAIL_FROM_NAME` | `Snipe-IT` | Default: `Snipe-IT`. |
| `SERVICE_PASSWORD_ROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
