# Windmill

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Windmill is a developer platform to build production-grade multi-steps automations and internal apps.

- **Documentation**: https://www.windmill.dev/docs/
- **Category**: `automation`
- **Tags**: windmill,workflow,automation,developer,platform

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir windmill-main && cd windmill-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/windmill-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/windmill-main/.env.example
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
| `db` | `postgres:18` | `127.0.0.1:8000:8000` |
| `windmill-server` | `ghcr.io/windmill-labs/windmill:1.875.0` | `-` |
| `windmill-worker-1` | `ghcr.io/windmill-labs/windmill:1.875.0` | `-` |
| `windmill-worker-2` | `ghcr.io/windmill-labs/windmill:1.875.0` | `-` |
| `windmill-worker-3` | `ghcr.io/windmill-labs/windmill:1.875.0` | `-` |
| `windmill-worker-native` | `ghcr.io/windmill-labs/windmill:1.875.0` | `-` |
| `lsp` | `ghcr.io/windmill-labs/windmill-lsp:1.603.4` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `POSTGRES_DB` | `windmill-db` | Default: `windmill-db`. |
| `SERVICE_URL_WINDMILL` | `http://127.0.0.1:8000` | Public/local URL for the service. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
