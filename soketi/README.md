# Soketi

Soketi is your simple, fast, and resilient open-source WebSockets server.

- **Documentation**: https://docs.soketi.app
- **Category**: `messaging`
- **Tags**: websockets,open,source,messaging

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir soketi && cd soketi
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/soketi/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/soketi/.env.example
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
| `soketi` | `quay.io/soketi/soketi:1.6-16-debian` | `127.0.0.1:6001:6001` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `DEBUG` | `0` | Default: `0`. |
| `SERVICE_USER_SOKETI` | `admin` | Default username. |
| `SERVICE_REALBASE64_64_SOKETIKEY` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `SERVICE_REALBASE64_64_SOKETISECRET` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `SOKETI_PUSHER_SCHEME` | `https` | Default: `https`. |
| `DEFAULT_APP_ENABLE_CLIENT_MESSAGES` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
