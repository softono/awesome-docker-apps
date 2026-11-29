# Soketi App Manager

Manage soketi websocket server and apps with ease.

- **Documentation**: https://github.com/rahulhaque/soketi-app-manager-filament
- **Category**: `devtools`
- **Tags**: soketi,websockets,app-manager,dashboard

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir soketi-app-manager && cd soketi-app-manager
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/soketi-app-manager/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/soketi-app-manager/.env.example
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
   ./scripts/setup.sh soketi-app-manager
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 soketi-app-manager
   ```

2. **Start the service:**
   ```bash
   cd soketi-app-manager
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `soketi-app-manager` | `ghcr.io/rahulhaque/soketi-app-manager-filament-alpine:1.1.8` | `127.0.0.1:8080:8080` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `AUTORUN_LARAVEL_MIGRATION` | `true` | Default: `true`. |
| `APP_DEBUG` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
