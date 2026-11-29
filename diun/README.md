# Diun

Docker Image Update Notifier is a CLI application to receive notifications when a Docker image is updated on a Docker registry.

- **Documentation**: https://crazymax.dev/diun/
- **Category**: `automation`
- **Tags**: docker, notifier, slack

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir diun && cd diun
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/diun/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/diun/.env.example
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
   ./scripts/setup.sh diun
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 diun
   ```

2. **Start the service:**
   ```bash
   cd diun
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `diun` | `crazymax/diun:4.33.1` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TIME_ZONE` | `Europe/Vienna` | Default: `Europe/Vienna`. |
| `LOG_LEVEL` | `info` | Default: `info`. |
| `LOG_JSON` | `false` | Default: `false`. |
| `DIUN_WATCH_WORKERS` | `20` | Default: `20`. |
| `DIUN_WATCH_SCHEDULE` | ` * */6 * * *` | Default: ` * */6 * * *`. |
| `DIUN_WATCH_JITTER` | `30s` | Default: `30s`. |
| `DIUN_PROVIDERS_DOCKER` | `true` | Default: `true`. |
| `DIUN_PROVIDERS_DOCKER_WATCHBYDEFAULT` | `true` | Default: `true`. |
| `SERVICE_WEBHOOK_URL_SLACK` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
