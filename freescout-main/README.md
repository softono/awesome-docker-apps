# Freescout

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

FreeScout is the super lightweight and powerful free open source help desk and shared inbox written in PHP (Laravel framework).

- **Documentation**: https://github.com/freescout-help-desk/freescout/wiki/
- **Category**: `helpdesk`
- **Tags**: helpdesk, support, ticketing, customer-support

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir freescout-main && cd freescout-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/freescout-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/freescout-main/.env.example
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
| `freescout` | `nfrastack/freescout:2.2.25` | `127.0.0.1:80:80` |
| `mariadb` | `mariadb:13.0.2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `MARIADB_DATABASE` | `freescout` | Default: `freescout`. |
| `SERVICE_USER_MARIADB` | `mariadb` | Username for mariadb. |
| `SERVICE_PASSWORD_MARIADB` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_URL_FREESCOUT` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `ADMIN_EMAIL` | `admin@example.com` | Default: `admin@example.com`. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `FREESCOUT_APP_DEBUG` | `false` | Default: `false`. |
| `TIMEZONE` | `UTC` | Default: `UTC`. |
| `SERVICE_PASSWORD_ROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
