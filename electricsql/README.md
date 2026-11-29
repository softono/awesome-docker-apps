# Electricsql

Sync shape-based subsets of your Postgres data over HTTP.

- **Documentation**: https://electric-sql.com/docs/guides/deployment
- **Category**: `backend`
- **Tags**: electric,electricsql,realtime,sync,postgresql

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir electricsql && cd electricsql
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/electricsql/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/electricsql/.env.example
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
   ./scripts/setup.sh electricsql
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 electricsql
   ```

2. **Start the service:**
   ```bash
   cd electricsql
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `electric` | `electricsql/electric:1.8.1` | `127.0.0.1:3000:3000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `DATABASE_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_PASSWORD_64_ELECTRIC` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `ELECTRIC_USAGE_REPORTING` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
