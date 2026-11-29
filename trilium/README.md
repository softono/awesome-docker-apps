# TriliumNext

Docker Compose setup for [TriliumNext Notes](https://github.com/TriliumNext/trilium) (`ghcr.io/triliumnext/trilium:latest`), bound to localhost for use behind a reverse proxy.

## Prerequisites

- Docker and Docker Compose (Linux; on Windows/macOS, remove the `/etc/localtime:/etc/localtime:ro` volume mount from `compose.yml` and rely on `TZ`)

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir trilium && cd trilium
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/trilium/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/trilium/.env.example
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

| Service | Container | Purpose |
| --- | --- | --- |
| `trilium` | `notes` | TriliumNext note-taking server & web UI (`127.0.0.1:8082`) |

## Documentation

### Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `Asia/Kolkata` | Container timezone. |
| `TRILIUM_PORT` | `8082` (Compose fallback `8080`) | Host and container listener port (`TRILIUM_NETWORK_PORT`). |
| `TRILIUM_PUBLIC_URL` | `https://notes.example.com` | Public URL used for `TRILIUM_NETWORK_CORSALLOWORIGIN`. |
| `TRILIUM_INSTANCE_NAME` | `Notes` | Display name shown in the browser tab and UI header (`TRILIUM_GENERAL_INSTANCENAME`). |
| `TRILIUM_NETWORK_TRUSTEDREVERSEPROXY` | `loopback` | Trusted proxy setting for `X-Forwarded-For` (`loopback` for host Nginx/Apache, or a Docker subnet like `172.18.0.0/16`). |

### `compose.yml` Parameters

- **`trilium` service (`notes`)**:
  - `image`: Uses `ghcr.io/triliumnext/trilium:latest` with `restart: unless-stopped`.
  - `ports`: Publishes `127.0.0.1:${TRILIUM_PORT:-8080}:${TRILIUM_PORT:-8080}` so Trilium is only accessible on localhost.
  - `volumes`:
    - `./data:/home/node/trilium-data`: Persists the SQLite database, `config.ini`, and automatic backups.
    - `/etc/localtime:/etc/localtime:ro`: Syncs host timezone on Linux.
  - `env_file` & `environment`: Loads `.env` and maps variables to `TRILIUM_NETWORK_*` and `TRILIUM_GENERAL_INSTANCENAME`.

## Useful Commands

```bash
# View logs
docker compose logs -f trilium

# Stop services
docker compose down
```
