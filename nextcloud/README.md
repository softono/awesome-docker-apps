# Nextcloud

NextCloud is a self-hosted, open-source platform that provides file storage, collaboration, and communication tools for seamless data management.

- **Documentation**: https://docs.nextcloud.com
- **Category**: `storage`
- **Tags**: cloud, collaboration, communication, filestorage, data

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh nextcloud
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 nextcloud
   ```

2. **Start the service:**
   ```bash
   cd nextcloud
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `nextcloud` | `lscr.io/linuxserver/nextcloud:35.0.3` | `127.0.0.1:80:80` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `Europe/Madrid` | Default: `Europe/Madrid`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
