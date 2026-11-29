# Libreoffice

LibreOffice is a free and powerful office suite.

- **Documentation**: https://docs.linuxserver.io/images/docker-libreoffice/
- **Category**: `productivity`
- **Tags**: office,document,spreadsheet,presentation,open-source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh libreoffice
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 libreoffice
   ```

2. **Start the service:**
   ```bash
   cd libreoffice
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `libreoffice` | `lscr.io/linuxserver/libreoffice:25.8.7` | `127.0.0.1:3000:3000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `PUID` | `1000` | Default: `1000`. |
| `PGID` | `1000` | Default: `1000`. |
| `TZ` | `Etc/UTC` | Default: `Etc/UTC`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
