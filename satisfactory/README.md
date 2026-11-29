# Satisfactory

Satisfactory Dedicated Server for hosting your own Satisfactory game sessions.

- **Documentation**: https://github.com/wolveix/satisfactory-server
- **Category**: `games`
- **Tags**: satisfactory, game-server, dedicated-server, steam, self-hosted, gaming

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir satisfactory && cd satisfactory
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/satisfactory/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/satisfactory/.env.example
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
| `satisfactory-server` | `wolveix/satisfactory-server:v1.9.11` | `${SERVER_GAME_PORT}:7777/tcp, ${SERVER_GAME_PORT}:7777/udp, ${SERVER_MESSAGING_PORT}:8888/tcp` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVER_GAME_PORT` | `7777` | Default: `7777`. |
| `SERVER_MESSAGING_PORT` | `8888` | Default: `8888`. |
| `AUTOSAVE_NUM` | `5` | Default: `5`. |
| `DEBUG` | `false` | Default: `false`. |
| `DISABLE_SEASONAL_EVENTS` | `false` | Default: `false`. |
| `LOG` | `false` | Default: `false`. |
| `MAX_OBJECTS` | ``(empty)`` | Required configuration value (set before starting). |
| `MAX_PLAYERS` | ``(empty)`` | Required configuration value (set before starting). |
| `MAX_TICK_RATE` | `30` | Default: `30`. |
| `MULTI_HOME` | `::` | Default: `::`. |
| `PGID` | ``(empty)`` | Required configuration value (set before starting). |
| `PUID` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVER_STREAMING` | `true` | Default: `true`. |
| `SKIP_UPDATE` | `false` | Default: `false`. |
| `STEAM_BETA` | `false` | Default: `false`. |
| `TIMEOUT` | `30` | Default: `30`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
