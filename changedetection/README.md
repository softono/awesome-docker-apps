# Changedetection

Website change detection monitor and notifications.

- **Documentation**: https://github.com/dgtlmoon/changedetection.io/
- **Category**: `monitoring`
- **Tags**: web, alert, monitor

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir changedetection && cd changedetection
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/changedetection/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/changedetection/.env.example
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

| Service | Image | Ports |
| --- | --- | --- |
| `changedetection` | `ghcr.io/dgtlmoon/changedetection.io:0.70.3` | `127.0.0.1:5000:5000` |
| `browser-sockpuppet-chrome` | `dgtlmoon/sockpuppetbrowser:0.0.5` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_CHANGEDETECTION` | `http://127.0.0.1:5000` | Public/local URL for the service. |
| `PUID` | `1000` | Default: `1000`. |
| `PGID` | `1000` | Default: `1000`. |
| `PLAYWRIGHT_DRIVER_URL` | `ws://browser-sockpuppet-chrome:3000` | Default: `ws://browser-sockpuppet-chrome:3000`. |
| `HIDE_REFERER` | `true` | Default: `true`. |
| `FETCH_WORKERS` | `10` | Default: `10`. |
| `MINIMUM_SECONDS_RECHECK_TIME` | `3` | Default: `3`. |
| `DISABLE_VERSION_CHECK` | `true` | Default: `true`. |
| `SCREENSHOT_MAX_HEIGHT` | `16000` | Default: `16000`. |
| `TZ` | `UTC` | Default: `UTC`. |
| `LOGGER_LEVEL` | `DEBUG` | Default: `DEBUG`. |
| `SCREEN_WIDTH` | `1920` | Default: `1920`. |
| `SCREEN_HEIGHT` | `1024` | Default: `1024`. |
| `SCREEN_DEPTH` | `16` | Default: `16`. |
| `MAX_CONCURRENT_CHROME_PROCESSES` | `10` | Default: `10`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
