# Qbittorrent

The qBittorrent project aims to provide an open-source software alternative to μTorrent.

- **Documentation**: https://docs.linuxserver.io/images/docker-qbittorrent/
- **Category**: `media`
- **Tags**: torrent, streaming, webui

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir qbittorrent && cd qbittorrent
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/qbittorrent/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/qbittorrent/.env.example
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
| `qbit` | `lscr.io/linuxserver/qbittorrent:5.3.0` | `127.0.0.1:8080:8080` |
| `vuetorrent-backend` | `ghcr.io/vuetorrent/vuetorrent-backend:2.7.4` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `WEBUI_PORT` | `8080` | Default: `8080`. |
| `RELEASE_TYPE` | `stable` | Default: `stable`. |
| `UPDATE_VT_CRON` | `"0 * * * *"` | Default: `"0 * * * *"`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
