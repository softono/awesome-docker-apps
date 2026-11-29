# Beszel

A lightweight server resource monitoring hub with historical data, docker stats, and alerts.

- **Documentation**: https://github.com/henrygd/beszel?tab=readme-ov-file#getting-started
- **Category**: `monitoring`
- **Tags**: beszel,monitoring,server,stats,alerts

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir beszel && cd beszel
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/beszel/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/beszel/.env.example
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
| `beszel` | `henrygd/beszel:0.21.2` | `127.0.0.1:8090:8090` |
| `beszel-agent` | `henrygd/beszel-agent:0.21.2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `CONTAINER_DETAILS` | `true` | Default: `true`. |
| `SHARE_ALL_SYSTEMS` | `false` | Default: `false`. |
| `TOKEN` | ``(empty)`` | Required configuration value (set before starting). |
| `KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `DISABLE_SSH` | `false` | Default: `false`. |
| `LOG_LEVEL` | `warn` | Default: `warn`. |
| `SKIP_GPU` | `false` | Default: `false`. |
| `SYSTEM_NAME` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
