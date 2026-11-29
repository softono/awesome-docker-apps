# Simstudio

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Open source platform for building and running AI agents.

- **Documentation**: https://docs.sim.ai
- **Category**: `ai`
- **Tags**: ai,agents,automation,workflows,postgresql

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir simstudio-main && cd simstudio-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/simstudio-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/simstudio-main/.env.example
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
| `simstudio` | `ghcr.io/simstudioai/simstudio:v0.9.66` | `127.0.0.1:3000:3000` |
| `gateway` | `caddy:2.11.9-alpine` | `-` |
| `realtime` | `ghcr.io/simstudioai/realtime:v0.9.66` | `-` |
| `redis` | `redis:7.4.12-alpine` | `-` |
| `migrations` | `ghcr.io/simstudioai/migrations:v0.9.66` | `-` |
| `cron` | `ghcr.io/simstudioai/cron:v0.9.66` | `-` |
| `db` | `pgvector/pgvector:0.8.7-pg17` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `simstudio` | Default: `simstudio`. |
| `SERVICE_URL_SIMSTUDIO` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `TRUSTED_ORIGINS` | ``(empty)`` | Optional configuration value. |
| `SERVICE_HEX_64_BETTERAUTHSECRET` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `SERVICE_HEX_64_ENCRYPTIONKEY` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `API_ENCRYPTION_KEY` | ``(empty)`` | Optional configuration value. |
| `SERVICE_HEX_64_INTERNALAPISECRET` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `SERVICE_HEX_64_CRONSECRET` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `REDIS_URL` | `redis://redis:6379` | Default: `redis://redis:6379`. |
| `COPILOT_API_KEY` | ``(empty)`` | Optional configuration value. |
| `SIM_AGENT_API_URL` | ``(empty)`` | Optional configuration value. |
| `OLLAMA_URL` | `http://localhost:11434` | Default: `http://localhost:11434`. |
| `SOCKET_SERVER_URL` | `http://realtime:3002` | Default: `http://realtime:3002`. |
| `NEXT_PUBLIC_SOCKET_URL` | ``(empty)`` | Optional configuration value. |
| `ADMISSION_GATE_MAX_INFLIGHT` | `500` | Default: `500`. |
| `TZ` | `UTC` | Default: `UTC`. |

## Included Files

- `Caddyfile`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
