# Jean

Open-source desktop and server client for orchestrating AI coding agents.

- **Documentation**: https://github.com/coollabsio/jean/blob/main/docs/headless-server.md
- **Category**: `development`
- **Tags**: jean,ai,coding,agents,development,git,worktrees

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir jean && cd jean
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/jean/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/jean/.env.example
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
| `jean` | `ghcr.io/coollabsio/jean-server:${JEAN_VERSION:-v1.0.16}` | `127.0.0.1:3456:3456` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `JEAN_VERSION` | `v1.0.16` | Default: `v1.0.16`. |
| `JEAN_HEADLESS` | `1` | Default: `1`. |
| `JEAN_HOST` | `0.0.0.0` | Default: `0.0.0.0`. |
| `JEAN_PORT` | `3456` | Default: `3456`. |
| `SERVICE_PASSWORD_64_JEAN` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `JEAN_NO_TOKEN` | `0` | Default: `0`. |
| `JEAN_ALLOW_UNSAFE_NO_TOKEN` | `0` | Default: `0`. |
| `JEAN_ALLOW_NATIVE_OPEN` | `0` | Default: `0`. |
| `JEAN_ALLOWED_ORIGINS` | ``(empty)`` | Optional configuration value. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
