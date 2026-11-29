# Uptime Kuma With Mariadb

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Uptime Kuma is a monitoring tool for tracking the status and performance of your applications in real-time.

- **Documentation**: https://github.com/louislam/uptime-kuma?tab=readme-ov-file
- **Category**: `monitoring`
- **Tags**: monitoring, status, performance, web, services, applications, real-time

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir uptime-kuma-with-mariadb-main && cd uptime-kuma-with-mariadb-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/uptime-kuma-with-mariadb-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/uptime-kuma-with-mariadb-main/.env.example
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
| `uptime-kuma` | `louislam/uptime-kuma:2` | `127.0.0.1:3001:3001` |
| `mariadb` | `mariadb:11` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `Etc/UTC` | Default: `Etc/UTC`. |
| `SERVICE_USER_MARIADB` | `mariadb` | Username for mariadb. |
| `SERVICE_PASSWORD_MARIADB` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_ROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MYSQL_DATABASE` | `uptime-kuma-db` | Default: `uptime-kuma-db`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
