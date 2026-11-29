# OpenViking

Docker Compose setup for [OpenViking](https://github.com/volcengine/OpenViking) (`ghcr.io/volcengine/openviking:latest`), including the server, VikingBot, web console UI, and optional MCP gateway.

## Prerequisites

- Docker and Docker Compose
- An `ov.conf` file in `openviking/ov.conf` for model providers and authentication

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir openviking && cd openviking
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/openviking/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/openviking/.env.example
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
| `openviking` | `memory` | OpenViking server, VikingBot & web console UI (`127.0.0.1:8084`), plus optional MCP gateway (`127.0.0.1:8085`) |

## Documentation

### Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `OPENVIKING_SERVER_PORT` | `8084` (Compose fallback `1933`) | Port the OpenViking HTTP server listens on and exposes on `127.0.0.1`. |
| `OPENVIKING_PUBLIC_BASE_URL` | `https://memory.example.com` | Public URL used for CORS, link generation, and OAuth redirects. |
| `OPENVIKING_GATEWAY_ENABLED` | `false` | Enables the built-in MCP gateway when `true`. |
| `OPENVIKING_GATEWAY_PORT` | `8085` (Compose fallback `1934`) | Host and container port for the optional MCP gateway. |
| `OPENVIKING_GATEWAY_MANAGEMENT_KEY` | Generated (`base64\|32`) | Secret key used to authenticate gateway management requests. |
| `OPENVIKING_GATEWAY_ENCRYPTION_KEY` | *(empty)* | Legacy encryption key for migrating v0.5.0 gateway data; remove after first startup. |

### `compose.yml` Parameters

- **`openviking` service (`memory`)**:
  - `image`: Uses `ghcr.io/volcengine/openviking:latest` with `restart: unless-stopped`.
  - `ports`: Publishes `127.0.0.1:${OPENVIKING_SERVER_PORT:-1933}:${OPENVIKING_SERVER_PORT:-1933}` and `127.0.0.1:${OPENVIKING_GATEWAY_PORT:-1934}:${OPENVIKING_GATEWAY_PORT:-1934}`.
  - `volumes`:
    - `./data:/app/.openviking`: Persistent indexes, RAGFS files, and SQLite metadata.
    - `./ov.conf:/root/.openviking/ov.conf:ro`: Read-only provider and auth configuration.
  - `env_file` & `environment`: Loads `.env` and passes server and gateway configuration variables.

## Useful Commands

```bash
# View logs
docker compose logs -f openviking

# Stop services
docker compose down
```
