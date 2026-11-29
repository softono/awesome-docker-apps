# Healthchecks

Healthchecks is a cron job monitoring service. It listens for HTTP requests and email messages from your cron jobs and scheduled tasks.

- **Documentation**: https://healthchecks.io/docs
- **Category**: `monitoring`
- **Tags**: monitoring, status, performance, web, services, applications, real-time

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir healthchecks && cd healthchecks
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/healthchecks/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/healthchecks/.env.example
   ```

2. **Configure `.env`:**

   **Option A: Automated (Recommended)** — Download and run the setup script to create `.env` and automatically generate secure random values for any `generate_random_key:<type>|<length>` placeholders (`alnum`, `hex`, or `base64`):

   **Linux / macOS / Git Bash:**
   ```bash
   curl -fsSL -o setup.sh https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.sh
   chmod +x setup.sh
   ./setup.sh
   ```

   **Windows (PowerShell):**
   ```powershell
   curl.exe -fsSL -o setup.ps1 https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.ps1
   .\setup.ps1
   ```

   **Option B: Manual** — Copy `.env.example` to `.env` and replace any `generate_random_key:<type>|<length>` placeholders manually (for example using `openssl rand -hex 16`):
   ```bash
   cp .env.example .env
   ```

   Open `.env` and customize any domains, ports, or credentials as needed.

3. **Start the service:**
   ```bash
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
