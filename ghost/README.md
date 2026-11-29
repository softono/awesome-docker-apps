# Ghost

Ghost is a content management system (CMS) and blogging platform.

- **Documentation**: https://ghost.org
- **Category**: `cms`
- **Tags**: cms, blog, content, management, system

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir ghost && cd ghost
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/ghost/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/ghost/.env.example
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
