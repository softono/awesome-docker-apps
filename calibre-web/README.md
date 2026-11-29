# Calibre Web

Calibre-web is a web app providing a clean interface for browsing, reading and downloading eBooks.

- **Documentation**: https://github.com/linuxserver/docker-calibre-web
- **Category**: `media`
- **Tags**: calibre,calibre-web,ebook,library,epub,ereader,kindle,book,reader

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir calibre-web && cd calibre-web
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/calibre-web/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/calibre-web/.env.example
   ```

2. **Configure `.env`:**

   **Option A: Automated (Recommended)** — Download and run the setup script to create `.env` and automatically generate secure random values for any `generate_random_key:<type>|<length>` placeholders (`alnum`, `hex`, or `base64`):

   **Linux / macOS / Git Bash:**
   ```bash
   curl -fsSL -o setup.sh https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.sh
   chmod +x setup.sh
   ./setup.sh
   ```

   **Windows (PowerShell):**
   ```powershell
   curl.exe -fsSL -o setup.ps1 https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.ps1
   .\setup.ps1
   ```

   **Option B: Manual** — Copy `.env.example` to `.env` and replace any `generate_random_key:<type>|<length>` placeholders manually (for example using `openssl rand -hex 16`):
   ```bash
   cp .env.example .env
   ```

   Open `.env` and customize any domains, ports, or credentials as needed.

3. **Start the service:**
   ```bash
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
