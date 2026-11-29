# Radarr

Radarr⁠ - A fork of Sonarr to work with movies à la Couchpotato.

- **Documentation**: https://hub.docker.com/r/linuxserver/radarr
- **Category**: `media`
- **Tags**: media, server, movies

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir radarr && cd radarr
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/radarr/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/radarr/.env.example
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
   ./scripts/setup.sh radarr
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 radarr
   ```

2. **Start the service:**
   ```bash
   cd radarr
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `radarr` | `lscr.io/linuxserver/radarr:7.0.3` | `127.0.0.1:7878:7878` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `America/Toronto` | Default: `America/Toronto`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
