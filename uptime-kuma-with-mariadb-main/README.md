# Uptime Kuma With Mariadb

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Uptime Kuma is a monitoring tool for tracking the status and performance of your applications in real-time.

- **Documentation**: https://github.com/louislam/uptime-kuma?tab=readme-ov-file
- **Category**: `monitoring`
- **Tags**: monitoring, status, performance, web, services, applications, real-time

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh uptime-kuma-with-mariadb
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 uptime-kuma-with-mariadb
   ```

2. **Start the service:**
   ```bash
   cd uptime-kuma-with-mariadb
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `uptime-kuma` | `louislam/uptime-kuma:2` | `127.0.0.1:3001:3001` |
| `mariadb` | `mariadb:11` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `Etc/UTC` | Default: `Etc/UTC`. |
| `SERVICE_USER_MARIADB` | `mariadb` | Username for mariadb. |
| `SERVICE_PASSWORD_MARIADB` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_ROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MYSQL_DATABASE` | `uptime-kuma-db` | Default: `uptime-kuma-db`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
