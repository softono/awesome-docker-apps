# Navidrome

Standalone server, that allows you to browse and listen to your music collection using a web browser or any Subsonic-compatible client.

- **Documentation**: https://www.navidrome.org/docs/
- **Category**: `media`
- **Tags**: media, server, music, subsonic

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir navidrome && cd navidrome
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/navidrome/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/navidrome/.env.example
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
   ./scripts/setup.sh navidrome
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 navidrome
   ```

2. **Start the service:**
   ```bash
   cd navidrome
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `navidrome` | `deluan/navidrome:0.64.2` | `127.0.0.1:4533:4533` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_NAVIDROME` | `http://127.0.0.1:4533` | Public/local URL for the service. |
| `ND_SCANSCHEDULE` | `1h` | Default: `1h`. |
| `ND_LOGLEVEL` | `info` | Default: `info`. |
| `ND_SESSIONTIMEOUT` | `24h` | Default: `24h`. |
| `ND_ENABLEINSIGHTSCOLLECTOR` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
