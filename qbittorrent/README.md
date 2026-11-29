# Qbittorrent

The qBittorrent project aims to provide an open-source software alternative to μTorrent.

- **Documentation**: https://docs.linuxserver.io/images/docker-qbittorrent/
- **Category**: `media`
- **Tags**: torrent, streaming, webui

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir qbittorrent && cd qbittorrent
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/qbittorrent/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/qbittorrent/.env.example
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
   ./scripts/setup.sh qbittorrent
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 qbittorrent
   ```

2. **Start the service:**
   ```bash
   cd qbittorrent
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
