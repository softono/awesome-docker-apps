# Once Campfire

Super simple group chat, without a subscription.

- **Documentation**: https://github.com/basecamp/once-campfire
- **Category**: `messaging`
- **Tags**: campfire,chat,communication,rails,once,basecamp,37signals

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir once-campfire && cd once-campfire
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/once-campfire/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/once-campfire/.env.example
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
| `campfire` | `ghcr.io/basecamp/once-campfire:${TAG:-v1.5.10}` | `127.0.0.1:80:80` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TAG` | `v1.5.10` | Default: `v1.5.10`. |
| `SERVICE_BASE64_64_CAMPFIRE` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `VAPID_PUBLIC_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `VAPID_PRIVATE_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `DISABLE_SSL` | `true` | Default: `true`. |
| `SSL_DOMAIN` | `false` | Default: `false`. |
| `SKIP_TELEMETRY` | `true` | Default: `true`. |
| `SENTRY_DSN` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
