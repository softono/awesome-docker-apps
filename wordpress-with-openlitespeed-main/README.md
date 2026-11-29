# Wordpress With Openlitespeed

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

WordPress served by OpenLiteSpeed, a high-performance web server with built-in LSPHP and HTTP/3.

- **Documentation**: https://openlitespeed.org/kb/
- **Category**: `cms`
- **Tags**: cms, blog, wordpress, openlitespeed, litespeed, php, mariadb

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh wordpress-with-openlitespeed
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 wordpress-with-openlitespeed
   ```

2. **Start the service:**
   ```bash
   cd wordpress-with-openlitespeed
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `openlitespeed` | `litespeedtech/openlitespeed:1.9.4-lsphp83` | `127.0.0.1:80:80` |
| `wordpress-init` | `wordpress:7.1-php8.3-fpm` | `-` |
| `mariadb` | `mariadb:11` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `UTC` | Default: `UTC`. |
| `WORDPRESS_DB_NAME` | `wordpress` | Default: `wordpress`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
