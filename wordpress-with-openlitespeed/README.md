# Wordpress With Openlitespeed

WordPress served by OpenLiteSpeed, a high-performance web server with built-in LSPHP and HTTP/3.

- **Documentation**: https://openlitespeed.org/kb/
- **Category**: `cms`
- **Tags**: cms, blog, wordpress, openlitespeed, litespeed, php, mariadb

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir wordpress-with-openlitespeed && cd wordpress-with-openlitespeed
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/wordpress-with-openlitespeed/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/wordpress-with-openlitespeed/.env.example
   ```

2. **Configure `.env`:**
   ```bash
   cp .env.example .env
   ```
   Open `.env` and customize domains, ports, or credentials. If the file contains any `generate_random_key:<type>|<length>` placeholders, replace them with your own secure random values (for example using `openssl rand -hex 16`).

3. **Start the service:**
   ```bash
   docker compose up -d
   ```

### Method 2: Clone the Full Repository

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
