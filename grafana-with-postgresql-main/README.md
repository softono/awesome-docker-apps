# Grafana With Postgresql

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Grafana is the open source analytics & monitoring solution for every database.

- **Documentation**: https://grafana.com
- **Category**: `monitoring`
- **Tags**: grafana,analytics,monitoring,dashboard

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh grafana-with-postgresql
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 grafana-with-postgresql
   ```

2. **Start the service:**
   ```bash
   cd grafana-with-postgresql
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `grafana` | `grafana/grafana:13.3.1` | `127.0.0.1:3000:3000` |
| `postgresql` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_GRAFANA` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_FQDN_GRAFANA` | `localhost` | Domain/hostname for the service. |
| `SERVICE_PASSWORD_GRAFANA` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `grafana` | Default: `grafana`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
