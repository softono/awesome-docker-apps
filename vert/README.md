# Vert

The next-generation file converter. Open source, fully local and free forever.

- **Documentation**: https://github.com/VERT-sh/VERT
- **Category**: `devtools`
- **Tags**: converter,file,documents,files,ffmpeg,wasm

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir vert && cd vert
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/vert/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/vert/.env.example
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
   ./scripts/setup.sh vert
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 vert
   ```

2. **Start the service:**
   ```bash
   cd vert
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `vert` | `ghcr.io/vert-sh/vert:latest` | `127.0.0.1:80:80` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_VERT_80` | `http://127.0.0.1:80` | Public/local URL for the service. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
