# Qbittorrent

The qBittorrent project aims to provide an open-source software alternative to μTorrent.

- **Documentation**: https://docs.linuxserver.io/images/docker-qbittorrent/
- **Category**: `media`
- **Tags**: torrent, streaming, webui

## Getting Started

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
