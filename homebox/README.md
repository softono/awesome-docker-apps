# Homebox

Homebox is the inventory and organization system built for the Home User.

- **Documentation**: https://github.com/sysadminsmedia/homebox
- **Category**: `productivity`
- **Tags**: inventory, home, organize

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir homebox && cd homebox
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/homebox/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/homebox/.env.example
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
| `homebox` | `ghcr.io/sysadminsmedia/homebox:0.27.1` | `127.0.0.1:7745:7745` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `HBOX_OPTIONS_ALLOW_REGISTRATION` | `false` | Default: `false`. |
| `HBOX_LOG_LEVEL` | `info` | Default: `info`. |
| `HBOX_LOG_FORMAT` | `text` | Default: `text`. |
| `HBOX_WEB_MAX_UPLOAD_SIZE` | `10` | Default: `10`. |
| `HBOX_MAILER_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `HBOX_MAILER_PORT` | `587` | Default: `587`. |
| `HBOX_MAILER_USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `HBOX_MAILER_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `HBOX_MAILER_FROM` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
