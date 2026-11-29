# Freshrss

A free, self-hostable feed aggregator.

- **Documentation**: https://freshrss.org/index.html
- **Category**: `RSS`
- **Tags**: rss, feed

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh freshrss
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 freshrss
   ```

2. **Start the service:**
   ```bash
   cd freshrss
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `freshrss` | `freshrss/freshrss:1.30.4` | `127.0.0.1:80:80` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `CRON_MIN` | `1,31` | Default: `1,31`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
