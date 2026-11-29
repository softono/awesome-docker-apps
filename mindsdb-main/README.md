# Mindsdb

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

MindsDB is the platform for building AI from enterprise data, enabling smarter organizations.

- **Documentation**: https://docs.mindsdb.com/what-is-mindsdb
- **Category**: `ai`
- **Tags**: mysql, postgresdb, machine-learning, ai

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir mindsdb-main && cd mindsdb-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/mindsdb-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/mindsdb-main/.env.example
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
| `mindsdb` | `mindsdb/mindsdb:v26.1.0` | `127.0.0.1:47334:47334` |
| `postgresql` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `FLASK_DEBUG` | `1` | Default: `1`. |
| `OPENAI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `LANGFUSE_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `LANGFUSE_PUBLIC_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `LANGFUSE_SECRET_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `LANGFUSE_RELEASE` | `local` | Default: `local`. |
| `LANGFUSE_DEBUG` | `False` | Default: `False`. |
| `LANGFUSE_TIMEOUT` | `10` | Default: `10`. |
| `LANGFUSE_SAMPLE_RATE` | `1.0` | Default: `1.0`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `mindsdb-db` | Default: `mindsdb-db`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
