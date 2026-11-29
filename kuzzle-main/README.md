# Kuzzle

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Kuzzle is a generic backend offering the basic building blocks common to every application.

- **Documentation**: https://kuzzle.io
- **Category**: `backend`
- **Tags**: backend, api, realtime, websocket, mqtt, rest, sdk, iot, geofencing, low-code

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir kuzzle-main && cd kuzzle-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/kuzzle-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/kuzzle-main/.env.example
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
| `redis` | `redis:8-alpine` | `127.0.0.1:7512:7512` |
| `elasticsearch` | `kuzzleio/elasticsearch:7` | `-` |
| `kuzzle` | `kuzzleio/kuzzle:2.61.2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `DEBUG` | `kuzzle:cluster:sync` | Default: `kuzzle:cluster:sync`. |
| `DEBUG_DEPTH` | `0` | Default: `0`. |
| `DEBUG_MAX_ARRAY` | `100` | Default: `100`. |
| `DEBUG_EXPAND` | `off` | Default: `off`. |
| `DEBUG_COLORS` | `on` | Default: `on`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
