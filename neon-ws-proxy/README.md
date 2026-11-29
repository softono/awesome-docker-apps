# Neon Ws Proxy

The database you love, on a serverless platform designed to help you build reliable and scalable applications faster.

- **Documentation**: https://neon.tech
- **Category**: `proxy`
- **Tags**: proxy, neon, postgresql

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh neon-ws-proxy
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 neon-ws-proxy
   ```

2. **Start the service:**
   ```bash
   cd neon-ws-proxy
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `neon-proxy` | `ghcr.io/neondatabase/wsproxy:latest` | `127.0.0.1:2112:2112` |
| `postgres` | `postgres:17-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRESQL` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRESQL_DATABASE` | `postgres` | Default: `postgres`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
