# Seafile

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Open source cloud storage system for file sync, share and document collaboration

- **Documentation**: https://manual.seafile.com
- **Category**: `storage`
- **Tags**: file-manager,file-sharing,storage

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir seafile-main && cd seafile-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/seafile-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/seafile-main/.env.example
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
| `seafile` | `seafileltd/seafile-mc:12.0-latest` | `127.0.0.1:80:80` |
| `seadoc` | `seafileltd/sdoc-server:1.0-latest` | `-` |
| `mariadb` | `mariadb:11` | `-` |
| `memcached` | `memcached:1.6.45` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_FQDN_SEAFILE` | `localhost` | Domain/hostname for the service. |
| `SERVICE_PASSWORD_MYSQLROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SEAFILE_MYSQL_DB_CCNET_DB_NAME` | `ccnet_db` | Default: `ccnet_db`. |
| `SEAFILE_MYSQL_DB_SEAFILE_DB_NAME` | `seafile_db` | Default: `seafile_db`. |
| `SEAFILE_MYSQL_DB_SEAHUB_DB_NAME` | `seahub_db` | Default: `seahub_db`. |
| `TIME_ZONE` | `UTC` | Default: `UTC`. |
| `INIT_SEAFILE_ADMIN_EMAIL` | `test@example.com` | Default: `test@example.com`. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SITE_ROOT` | `/` | Default: `/`. |
| `NON_ROOT` | `false` | Default: `false`. |
| `SERVICE_PASSWORD_64_JWT` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SEAFILE_LOG_TO_STDOUT` | `true` | Default: `true`. |
| `SERVICE_URL_SEAFILE` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `ENABLE_SEADOC` | `true` | Default: `true`. |
| `SERVICE_URL_SEADOC` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `MYSQL_DATABASE` | `seafile-db` | Default: `seafile-db`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
