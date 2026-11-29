# Calibre Web Automated Book Downloader

An intuitive web interface for searching and requesting book downloads, designed to work seamlessly with Calibre-Web-Automated.

- **Documentation**: https://github.com/calibrain/calibre-web-automated-book-downloader
- **Category**: `media`
- **Tags**: calibre,calibre-web,ebook,library,epub,ereader,kindle,book,reader,download,downloader

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir calibre-web-automated-book-downloader && cd calibre-web-automated-book-downloader
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/calibre-web-automated-book-downloader/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/calibre-web-automated-book-downloader/.env.example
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
   ./scripts/setup.sh calibre-web-automated-book-downloader
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 calibre-web-automated-book-downloader
   ```

2. **Start the service:**
   ```bash
   cd calibre-web-automated-book-downloader
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `calibre-web-automated` | `crocodilestick/calibre-web-automated:v4.0.8` | `127.0.0.1:8083:8083` |
| `calibre-web-downloader` | `ghcr.io/calibrain/calibre-web-automated-book-downloader:1.7.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `PUID` | `1000` | Default: `1000`. |
| `PGID` | `1000` | Default: `1000`. |
| `TZ` | `UTC` | Default: `UTC`. |
| `NETWORK_SHARE_MODE` | `false` | Default: `false`. |
| `FLASK_PORT` | `8084` | Default: `8084`. |
| `LOG_LEVEL` | `info` | Default: `info`. |
| `BOOK_LANGUAGE` | `en` | Default: `en`. |
| `USE_BOOK_TITLE` | `true` | Default: `true`. |
| `APP_ENV` | `prod` | Default: `prod`. |
| `UID` | `1000` | Default: `1000`. |
| `GID` | `100` | Default: `100`. |
| `CWA_DB_PATH` | `/cwa-config/app.db` | Default: `/cwa-config/app.db`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
