# Beszel

A lightweight server resource monitoring hub with historical data, docker stats, and alerts.

- **Documentation**: https://github.com/henrygd/beszel?tab=readme-ov-file#getting-started
- **Category**: `monitoring`
- **Tags**: beszel,monitoring,server,stats,alerts

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir beszel && cd beszel
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/beszel/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/beszel/.env.example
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
   ./scripts/setup.sh beszel
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 beszel
   ```

2. **Start the service:**
   ```bash
   cd beszel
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
