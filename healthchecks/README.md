# Healthchecks

Healthchecks is a cron job monitoring service. It listens for HTTP requests and email messages from your cron jobs and scheduled tasks.

- **Documentation**: https://healthchecks.io/docs
- **Category**: `monitoring`
- **Tags**: monitoring, status, performance, web, services, applications, real-time

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh healthchecks
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 healthchecks
   ```

2. **Start the service:**
   ```bash
   cd healthchecks
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `healthchecks` | `healthchecks/healthchecks:v5.0.3` | `127.0.0.1:8000:8000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `ALLOWED_HOSTS` | `*` | Default: `*`. |
| `REGISTRATION_OPEN` | `True` | Default: `True`. |
| `DEBUG` | `False` | Default: `False`. |
| `SECRET_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_URL_HEALTHCHECKS` | `http://127.0.0.1:8000` | Public/local URL for the service. |
| `DEFAULT_FROM_EMAIL` | `fixme-email-address-here` | Default: `fixme-email-address-here`. |
| `EMAIL_HOST` | `my-smtp-server-here.com` | Default: `my-smtp-server-here.com`. |
| `EMAIL_PORT` | `465` | Default: `465`. |
| `EMAIL_HOST_USER` | `my_username` | Default: `my_username`. |
| `EMAIL_HOST_PASSWORD` | `mypassword` | Default: `mypassword`. |
| `EMAIL_USE_SSL` | `True` | Default: `True`. |
| `EMAIL_USE_TLS` | `False` | Default: `False`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
