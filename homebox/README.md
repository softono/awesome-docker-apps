# Homebox

Homebox is the inventory and organization system built for the Home User.

- **Documentation**: https://github.com/sysadminsmedia/homebox
- **Category**: `productivity`
- **Tags**: inventory, home, organize

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir homebox && cd homebox
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/homebox/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/homebox/.env.example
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
   ./scripts/setup.sh homebox
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 homebox
   ```

2. **Start the service:**
   ```bash
   cd homebox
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
