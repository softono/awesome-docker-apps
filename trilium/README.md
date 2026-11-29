# TriliumNext

Docker Compose setup for [TriliumNext Notes](https://github.com/TriliumNext/trilium) (`ghcr.io/triliumnext/trilium:latest`), bound to localhost for use behind a reverse proxy.

## Prerequisites

- Docker and Docker Compose (Linux; on Windows/macOS, remove the `/etc/localtime:/etc/localtime:ro` volume mount from `compose.yml` and rely on `TZ`)

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir trilium && cd trilium
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/trilium/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/trilium/.env.example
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
   From the repository root, run `scripts/setup.sh` to create `trilium/.env`, then update `TRILIUM_PUBLIC_URL` (and `TRILIUM_PORT` / `TRILIUM_INSTANCE_NAME` if needed):
   ```bash
   ./scripts/setup.sh trilium
   ```
   or
   ```bash
   cp .env.example .env
   ```
   copy the `.env.example` file to `.env` and edit it manually.

2. **Start the service:**
   ```bash
   cd trilium
   docker compose up -d
   ```

3. **Open TriliumNext:**
   Visit `http://127.0.0.1:8082` (or your configured `TRILIUM_PORT` / reverse proxy URL) in your browser.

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
