# Freshrss With Postgresql

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

A free, self-hostable feed aggregator.

- **Documentation**: https://freshrss.org/index.html
- **Category**: `RSS`
- **Tags**: rss, feed

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh freshrss-with-postgresql
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 freshrss-with-postgresql
   ```

2. **Start the service:**
   ```bash
   cd freshrss-with-postgresql
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `freshrss` | `freshrss/freshrss:1.30.4` | `127.0.0.1:80:80` |
| `freshrss-db` | `postgres:18` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `CRON_MIN` | `1,31` | Default: `1,31`. |
| `POSTGRESQL_DATABASE` | `freshrss` | Default: `freshrss`. |
| `SERVICE_USER_POSTGRESQL` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
