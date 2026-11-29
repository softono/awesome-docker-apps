# Ghost

Ghost is a content management system (CMS) and blogging platform.

- **Documentation**: https://ghost.org
- **Category**: `cms`
- **Tags**: cms, blog, content, management, system

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh ghost
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 ghost
   ```

2. **Start the service:**
   ```bash
   cd ghost
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `ghost` | `ghost:6` | `127.0.0.1:2368:2368` |
| `mysql` | `mysql:8.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `MYSQL_DATABASE` | `ghost` | Default: `ghost`. |
| `MAIL_OPTIONS_AUTH_PASS` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_OPTIONS_AUTH_USER` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_OPTIONS_SECURE` | `true` | Default: `true`. |
| `MAIL_OPTIONS_PORT` | `465` | Default: `465`. |
| `MAIL_OPTIONS_SERVICE` | `Mailgun` | Default: `Mailgun`. |
| `MAIL_OPTIONS_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_MYSQLROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
