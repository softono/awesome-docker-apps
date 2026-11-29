# Mealie

A recipe manager and meal planner.

- **Documentation**: https://docs.mealie.io/
- **Category**: `productivity`
- **Tags**: recipe manager, meal planner, cooking, food

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir mealie && cd mealie
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/mealie/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/mealie/.env.example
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
   ./scripts/setup.sh mealie
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 mealie
   ```

2. **Start the service:**
   ```bash
   cd mealie
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `mealie` | `ghcr.io/mealie-recipes/mealie:v3.31.0` | `127.0.0.1:9000:9000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `ALLOW_SIGNUP` | `true` | Default: `true`. |
| `PUID` | `1000` | Default: `1000`. |
| `PGID` | `1000` | Default: `1000`. |
| `TZ` | `Europe/Berlin` | Default: `Europe/Berlin`. |
| `MAX_WORKERS` | `1` | Default: `1`. |
| `WEB_CONCURRENCY` | `1` | Default: `1`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
