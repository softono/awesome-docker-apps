# Leantime

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Leantime is a goals focused project management system for non-project managers.

- **Documentation**: https://leantime.io
- **Category**: `productivity`
- **Tags**: project management,productivity,php,mysql,laravel,open source

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir leantime-main && cd leantime-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/leantime-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/leantime-main/.env.example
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
| `leantime` | `leantime/leantime:3.15.0` | `127.0.0.1:8080:8080` |
| `mysql` | `mysql:8.4` | `-` |
| `redis` | `redis:7-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_LEANTIME` | `http://127.0.0.1:8080` | Public/local URL for the service. |
| `SERVICE_USER_MYSQLDB` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQLDB` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `DB_NAME` | `leantime-db` | Default: `leantime-db`. |
| `SERVICE_PASSWORD_64_SALT` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SESSION_EXPIRATION` | `28800` | Default: `28800`. |
| `USE_REDIS` | `true` | Default: `true`. |
| `REDIS_PORT` | `6379` | Default: `6379`. |
| `REDIS_SCHEME` | `tcp` | Default: `tcp`. |
| `SERVICE_PASSWORD_MYSQLROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
