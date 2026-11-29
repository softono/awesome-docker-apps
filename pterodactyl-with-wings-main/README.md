# Pterodactyl With Wings

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Pterodactyl is a free, open-source game server management panel

- **Documentation**: https://pterodactyl.io/
- **Category**: `media`
- **Tags**: game, game server, management, panel, minecraft

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir pterodactyl-with-wings-main && cd pterodactyl-with-wings-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/pterodactyl-with-wings-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/pterodactyl-with-wings-main/.env.example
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
| `mariadb` | `mariadb:11.8` | `-` |
| `redis` | `redis:8.10.3-alpine` | `-` |
| `pterodactyl` | `ghcr.io/pterodactyl/panel:v1.15.2` | `-` |
| `wings` | `ghcr.io/pterodactyl/wings:v1.13.5` | `2022:2022` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `ADMIN_EMAIL` | `admin@example.com` | Default: `admin@example.com`. |
| `SERVICE_USER_ADMIN` | `admin` | Default username. |
| `ADMIN_FIRSTNAME` | `Admin` | Default: `Admin`. |
| `ADMIN_LASTNAME` | `User` | Default: `User`. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `PTERODACTYL_HTTPS` | `false` | Default: `false`. |
| `TIMEZONE` | `UTC` | Default: `UTC`. |
| `APP_SERVICE_AUTHOR` | `author@example.com` | Default: `author@example.com`. |
| `LOG_LEVEL` | `debug` | Default: `debug`. |

## Included Files

- `etc/entrypoint.sh`
- `etc/config.yml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
