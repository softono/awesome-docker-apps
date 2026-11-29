# Foundryvtt

Foundry Virtual Tabletop is a self-hosted & modern roleplaying platform

- **Documentation**: https://foundryvtt.com/kb/
- **Category**: `games`
- **Tags**: foundryvtt,foundry,vtt,ttrpg,roleplaying

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir foundryvtt && cd foundryvtt
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/foundryvtt/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/foundryvtt/.env.example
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
| `foundryvtt` | `felddy/foundryvtt:14.370.0` | `127.0.0.1:30000:30000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `FOUNDRY_USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `FOUNDRY_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `FOUNDRY_RELEASE_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `FOUNDRY_LICENSE_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `FOUNDRY_ADMIN` | `atropos` | Default: `atropos`. |
| `FOUNDRY_HOSTNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `FOUNDRY_ROUTE_PREFIX` | ``(empty)`` | Required configuration value (set before starting). |
| `FOUNDRY_PROXY_PORT` | `80` | Default: `80`. |
| `FOUNDRY_PROXY_SSL` | `true` | Default: `true`. |
| `FOUNDRY_AWS_CONFIG` | ``(empty)`` | Required configuration value (set before starting). |
| `FOUNDRY_LANGUAGE` | `en.core` | Default: `en.core`. |
| `FOUNDRY_CSS_THEME` | `foundry` | Default: `foundry`. |
| `FOUNDRY_MINIFY_STATIC_FILES` | `true` | Default: `true`. |
| `FOUNDRY_WORLD` | ``(empty)`` | Required configuration value (set before starting). |
| `FOUNDRY_TELEMETRY` | `false` | Default: `false`. |
| `TIMEZONE` | `UTC` | Default: `UTC`. |
| `FOUNDRY_DATA` | `/data/foundryvtt` | Default: `/data/foundryvtt`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
