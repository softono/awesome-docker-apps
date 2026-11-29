# Zero

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Query-driven sync engine for TypeScript apps backed by Postgres.

- **Documentation**: https://zero.rocicorp.dev/docs/deployment
- **Category**: `backend`
- **Tags**: sync, realtime, postgres, typescript, local-first

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir zero-main && cd zero-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/zero-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/zero-main/.env.example
   ```

2. **Configure `.env`:**
   ```bash
   cp .env.example .env
   ```
   Open `.env` and customize domains, ports, or credentials. If the file contains any `generate_random_key:<type>|<length>` placeholders, replace them with your own secure random values (for example using `openssl rand -hex 16`).

3. **Start the service:**
   ```bash
   docker compose up -d
   ```

### Method 2: Clone the Full Repository

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh zero
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 zero
   ```

2. **Start the service:**
   ```bash
   cd zero
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `zero` | `rocicorp/zero:1.12.0` | `127.0.0.1:4848:4848` |
| `postgres` | `postgres:18-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_64_POSTGRES` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `POSTGRES_DB` | `zero-db` | Default: `zero-db`. |
| `SERVICE_PASSWORD_64_ADMIN` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `ZERO_QUERY_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `ZERO_MUTATE_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `ZERO_ENABLE_CRUD_MUTATIONS` | `false` | Default: `false`. |
| `ZERO_NUM_SYNC_WORKERS` | `1` | Default: `1`. |
| `ZERO_APP_ID` | `zero` | Default: `zero`. |
| `ZERO_LOG_LEVEL` | `info` | Default: `info`. |
| `ZERO_ENABLE_TELEMETRY` | `true` | Default: `true`. |
| `ZERO_LAZY_STARTUP` | `false` | Default: `false`. |
| `ZERO_QUERY_API_KEY` | ``(empty)`` | Optional configuration value. |
| `ZERO_MUTATE_API_KEY` | ``(empty)`` | Optional configuration value. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
