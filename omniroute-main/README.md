# OmniRoute

Docker Compose setup for [OmniRoute](https://hub.docker.com/r/diegosouzapw/omniroute) (`diegosouzapw/omniroute:latest`), configured to connect to the shared `redis` container over the external `redis` Docker network.

## Prerequisites

- Docker and Docker Compose
- The `redis` stack running (creating the external `redis` Docker network and Redis instance)

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir omniroute-main && cd omniroute-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/omniroute-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/omniroute-main/.env.example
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
| `omniroute` | `omniroute` | OmniRoute dashboard (`:20128`), API (`:20129`), and Live-WS (`:20132`) |

## Documentation

### Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `DASHBOARD_PORT` | `20128` | Host and container port for the OmniRoute dashboard. |
| `API_PORT` | `20129` | Host and container port for the OmniRoute API. |
| `LIVE_WS_PORT` | `20132` | Host and container port for the Live WebSocket endpoint. |
| `APP_BIND_HOST` | `127.0.0.1` | Host IP address to bind published ports. Keep `127.0.0.1` unless `REQUIRE_API_KEY=true` or behind an auth-enforcing reverse proxy. |
| `REQUIRE_API_KEY` | `true` | Requires an API key / dashboard login on all requests. |
| `INITIAL_PASSWORD` | Generated (`alnum\|16`) | Initial dashboard password created on first boot. |
| `OMNIROUTE_MEMORY_MB` | `2048` | V8 old-space memory ceiling in MB. |
| `NEXT_PUBLIC_BASE_URL` | `https://your-domain.example.com` | Browser-facing origin when exposed behind a reverse proxy. |
| `BASE_URL` | `http://omniroute:20128` | Internal base URL for OmniRoute. |

### `compose.yml` Parameters

- **`omniroute` service (`omniroute`)**:
  - `image`: Uses `diegosouzapw/omniroute:latest` with `restart: unless-stopped` and `stop_grace_period: 40s`.
  - `env_file` & `environment`: Loads `.env` and sets `DATA_DIR=/app/data` and `REDIS_URL=redis://redis:6379`.
  - `ports`: Publishes `${APP_BIND_HOST:-127.0.0.1}` for `DASHBOARD_PORT` (`20128`), `API_PORT` (`20129`), and `LIVE_WS_PORT` (`20132`).
  - `volumes`: Mounts `./data:/app/data` for persistent SQLite storage and server state.
  - `networks`: Joins the external `redis` network.
  - `healthcheck`: Runs `node healthcheck.mjs` every 30s (`start_period: 20s`).

## Useful Commands

```bash
# View logs
docker compose logs -f omniroute

# Stop services
docker compose down
```
