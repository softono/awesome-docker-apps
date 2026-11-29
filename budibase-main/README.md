# Budibase

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Low code platform for building business apps and workflows in minutes. Supports PostgreSQL, MySQL, MSSQL, MongoDB, Rest API, Docker, K8s, and more.

- **Documentation**: https://docs.budibase.com/docs/docker-compose
- **Category**: `automation`
- **Tags**: budibase,low-code,business-apps,workflow,automation,postgresql,mysql,mssql,mongodb,docker,kubernetes

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir budibase-main && cd budibase-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/budibase-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/budibase-main/.env.example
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
   ./scripts/setup.sh budibase
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 budibase
   ```

2. **Start the service:**
   ```bash
   cd budibase
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `app-service` | `budibase.docker.scarf.sh/budibase/apps:v4.0.1` | `127.0.0.1:10000:10000` |
| `worker-service` | `budibase.docker.scarf.sh/budibase/worker:v4.0.1` | `-` |
| `minio-service` | `pgsty/silo:RELEASE.2026-10-15T00-00-00Z` | `-` |
| `proxy-service` | `budibase/proxy:v4.0.1` | `-` |
| `couchdb-service` | `budibase/database:2.1.0` | `-` |
| `redis-service` | `redis:8.10.3` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `BUDIBASE_ENVIRONMENT` | `PRODUCTION` | Default: `PRODUCTION`. |
| `ENABLE_ANALYTICS` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
