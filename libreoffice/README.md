# Libreoffice

LibreOffice is a free and powerful office suite.

- **Documentation**: https://docs.linuxserver.io/images/docker-libreoffice/
- **Category**: `productivity`
- **Tags**: office,document,spreadsheet,presentation,open-source

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir libreoffice && cd libreoffice
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/libreoffice/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/libreoffice/.env.example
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
