# Termix

All-in-One SSH & Remote Desktop management app.

- **Documentation**: https://docs.termix.site/install/server/docker
- **Category**: `developer-tools`
- **Tags**: ssh,terminal,remote-desktop,rdp,vnc,server-management,remote-access

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir termix && cd termix
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/termix/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/termix/.env.example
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
   ./scripts/setup.sh termix
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 termix
   ```

2. **Start the service:**
   ```bash
   cd termix
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `termix` | `ghcr.io/termix-ssh/termix:26.11.1` | `127.0.0.1:8080:8080` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `LOG_LEVEL` | `info` | Default: `info`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
