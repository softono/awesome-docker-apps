# Calibre Web

Calibre-web is a web app providing a clean interface for browsing, reading and downloading eBooks.

- **Documentation**: https://github.com/linuxserver/docker-calibre-web
- **Category**: `media`
- **Tags**: calibre,calibre-web,ebook,library,epub,ereader,kindle,book,reader

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir calibre-web && cd calibre-web
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/calibre-web/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/calibre-web/.env.example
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
   ./scripts/setup.sh calibre-web
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 calibre-web
   ```

2. **Start the service:**
   ```bash
   cd calibre-web
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `calibre-web` | `lscr.io/linuxserver/calibre-web:0.6.27` | `127.0.0.1:8083:8083` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `Etc/UTC` | Default: `Etc/UTC`. |
| `DOCKER_MODS` | `linuxserver/mods:universal-calibre` | Default: `linuxserver/mods:universal-calibre`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
