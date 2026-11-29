# Pgadmin

pgAdmin is a web-based database management tool for administering your PostgreSQL databases through a user-friendly interface.

- **Documentation**: https://www.pgadmin.org/docs/pgadmin4/latest/container_deployment.html
- **Category**: `database`
- **Tags**: database management

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh pgadmin
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 pgadmin
   ```

2. **Start the service:**
   ```bash
   cd pgadmin
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `pgadmin` | `dpage/pgadmin4:9.19.0` | `127.0.0.1:80:80` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `PGADMIN_DEFAULT_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |
| `PGADMIN_DEFAULT_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
