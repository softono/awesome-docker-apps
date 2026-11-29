# Beszel Agent

Monitoring agent for Beszel

- **Documentation**: https://www.beszel.dev/guide/agent-installation
- **Category**: `monitoring`
- **Tags**: beszel,monitoring,server,stats,alerts

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir beszel-agent && cd beszel-agent
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/beszel-agent/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/beszel-agent/.env.example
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
   ./scripts/setup.sh beszel-agent
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 beszel-agent
   ```

2. **Start the service:**
   ```bash
   cd beszel-agent
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `beszel-agent` | `henrygd/beszel-agent:0.21.2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `LISTEN` | `/beszel_socket/beszel.sock` | Default: `/beszel_socket/beszel.sock`. |
| `HUB_URL` | `$SERVICE_URL_BESZEL` | Default: `$SERVICE_URL_BESZEL`. |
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
