# Miniflux

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Miniflux is a minimalist and opinionated feed reader.

- **Documentation**: https://miniflux.app/docs/index.html
- **Category**: `RSS`
- **Tags**: miniflux,rss,feed,self,hosted

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh miniflux
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 miniflux
   ```

2. **Start the service:**
   ```bash
   cd miniflux
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `miniflux` | `ghcr.io/miniflux/miniflux:2.3.5` | `127.0.0.1:8080:8080` |
| `postgres` | `postgres:18-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_MINIFLUX` | `http://127.0.0.1:8080` | Public/local URL for the service. |
| `PORT` | `8080` | Default: `8080`. |
| `RUN_MIGRATIONS` | `1` | Default: `1`. |
| `CREATE_ADMIN` | `1` | Default: `1`. |
| `SERVICE_USER_ADMIN` | `admin` | Default username. |
| `SERVICE_PASSWORD_64_ADMIN` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `miniflux-db` | Default: `miniflux-db`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
