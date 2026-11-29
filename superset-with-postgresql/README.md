# Superset With Postgresql

Modern data exploration and visualization platform (unofficial community docker image)

- **Documentation**: https://github.com/amancevice/docker-superset
- **Category**: `analytics`
- **Tags**: analytics,bi,dashboard,database,sql,unofficial

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir superset-with-postgresql && cd superset-with-postgresql
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/superset-with-postgresql/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/superset-with-postgresql/.env.example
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
| `superset` | `amancevice/superset:6.1.0` | `127.0.0.1:8088:8088` |
| `postgres` | `postgres:18` | `-` |
| `redis` | `redis:8` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_BASE64_64_SUPERSETSECRETKEY` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `MAPBOX_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `superset-db` | Default: `superset-db`. |
| `SERVICE_PASSWORD_REDIS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Included Files

- `superset/superset_config.py`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
