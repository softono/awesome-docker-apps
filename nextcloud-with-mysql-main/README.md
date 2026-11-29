# Nextcloud With Mysql

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

NextCloud is a self-hosted, open-source platform that provides file storage, collaboration, and communication tools for seamless data management.

- **Documentation**: https://docs.nextcloud.com
- **Category**: `storage`
- **Tags**: cloud, collaboration, communication, filestorage, data

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir nextcloud-with-mysql-main && cd nextcloud-with-mysql-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/nextcloud-with-mysql-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/nextcloud-with-mysql-main/.env.example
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
| `nextcloud` | `lscr.io/linuxserver/nextcloud:35.0.3` | `127.0.0.1:80:80` |
| `nextcloud-db` | `mysql:8.4.2` | `-` |
| `redis` | `redis:7.4-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `Europe/Paris` | Default: `Europe/Paris`. |
| `MYSQL_DATABASE` | `nextcloud` | Default: `nextcloud`. |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_ROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
