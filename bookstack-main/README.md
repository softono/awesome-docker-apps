# Bookstack

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

BookStack is a simple, self-hosted, easy-to-use platform for organising and storing information

- **Documentation**: https://www.bookstackapp.com/docs/
- **Category**: `cms`
- **Tags**: free-and-open-source,mfa,dark-light-themes,searchable,connected,simple-interface,diagramms,notes

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir bookstack-main && cd bookstack-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/bookstack-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/bookstack-main/.env.example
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
