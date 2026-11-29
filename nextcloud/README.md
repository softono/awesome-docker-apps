# Nextcloud

NextCloud is a self-hosted, open-source platform that provides file storage, collaboration, and communication tools for seamless data management.

- **Documentation**: https://docs.nextcloud.com
- **Category**: `storage`
- **Tags**: cloud, collaboration, communication, filestorage, data

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir nextcloud && cd nextcloud
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/nextcloud/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/nextcloud/.env.example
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
