# Backrest

Backrest is a web UI and orchestrator for restic backup.

- **Documentation**: https://garethgeorge.github.io/backrest/
- **Category**: `storage`
- **Tags**: backup,restic,backrest,storage,recovery

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir backrest && cd backrest
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/backrest/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/backrest/.env.example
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
   ./scripts/setup.sh backrest
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 backrest
   ```

2. **Start the service:**
   ```bash
   cd backrest
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `backrest` | `ghcr.io/garethgeorge/backrest:v1.14.1-alpine` | `127.0.0.1:9898:9898` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `UTC` | Default: `UTC`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
