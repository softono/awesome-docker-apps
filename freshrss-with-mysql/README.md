# Freshrss With Mysql

A free, self-hostable feed aggregator.

- **Documentation**: https://freshrss.org/index.html
- **Category**: `RSS`
- **Tags**: rss, feed

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh freshrss-with-mysql
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 freshrss-with-mysql
   ```

2. **Start the service:**
   ```bash
   cd freshrss-with-mysql
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `freshrss` | `freshrss/freshrss:1.30.4` | `127.0.0.1:80:80` |
| `freshrss-db` | `mysql:8` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `CRON_MIN` | `1,31` | Default: `1,31`. |
| `MYSQL_DATABASE` | `freshrss` | Default: `freshrss`. |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
