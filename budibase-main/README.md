# Budibase

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Low code platform for building business apps and workflows in minutes. Supports PostgreSQL, MySQL, MSSQL, MongoDB, Rest API, Docker, K8s, and more.

- **Documentation**: https://docs.budibase.com/docs/docker-compose
- **Category**: `automation`
- **Tags**: budibase,low-code,business-apps,workflow,automation,postgresql,mysql,mssql,mongodb,docker,kubernetes

## Getting Started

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
