# Openwa With Postgresql And Redis

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Production OpenWA with PostgreSQL, Redis, and bundled dashboard.

- **Documentation**: https://github.com/rmyndharis/OpenWA
- **Category**: `messaging`
- **Tags**: whatsapp,api,gateway,messaging,automation,webhooks,postgresql,redis

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir openwa-with-postgresql-and-redis-main && cd openwa-with-postgresql-and-redis-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/openwa-with-postgresql-and-redis-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/openwa-with-postgresql-and-redis-main/.env.example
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
| `openwa` | `ghcr.io/rmyndharis/openwa:0.30.3` | `127.0.0.1:2785:2785` |
| `postgresql` | `postgres:16-alpine` | `-` |
| `openwa-redis` | `redis:7-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `OPENWA_PIDS_LIMIT` | `2048` | Default: `2048`. |
| `OPENWA_MEM_LIMIT` | `2g` | Default: `2g`. |
| `LOG_LEVEL` | `info` | Default: `info`. |
| `SERVICE_URL_OPENWA` | `http://127.0.0.1:2785` | Public/local URL for the service. |
| `SERVICE_PASSWORD_OPENWA` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `openwa` | Default: `openwa`. |
| `ENGINE_TYPE` | `whatsapp-web.js` | Default: `whatsapp-web.js`. |
| `AUTO_START_SESSIONS` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
