# Bookstack

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

BookStack is a simple, self-hosted, easy-to-use platform for organising and storing information

- **Documentation**: https://www.bookstackapp.com/docs/
- **Category**: `cms`
- **Tags**: free-and-open-source,mfa,dark-light-themes,searchable,connected,simple-interface,diagramms,notes

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh bookstack
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 bookstack
   ```

2. **Start the service:**
   ```bash
   cd bookstack
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `bookstack` | `lscr.io/linuxserver/bookstack:26.09.3` | `127.0.0.1:80:80` |
| `mariadb` | `lscr.io/linuxserver/mariadb:11.8.9` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_BOOKSTACK` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `SERVICE_PASSWORD_APPKEY` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `TZ` | `Europe/Berlin` | Default: `Europe/Berlin`. |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MYSQL_DATABASE` | `bookstack` | Default: `bookstack`. |
| `QUEUE_CONNECTION` | ``(empty)`` | Required configuration value (set before starting). |
| `GITHUB_APP_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `GITHUB_APP_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_DRIVER` | `smtp` | Default: `smtp`. |
| `MAIL_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_PORT` | `587` | Default: `587`. |
| `MAIL_ENCRYPTION` | `tls` | Default: `tls`. |
| `MAIL_USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_FROM` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_FROM_NAME` | `BookStack` | Default: `BookStack`. |
| `SERVICE_PASSWORD_MYSQLROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
