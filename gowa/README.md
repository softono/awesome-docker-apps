# Gowa

Golang WhatsApp - Built with Go for efficient memory use

- **Documentation**: https://github.com/aldinokemal/go-whatsapp-web-multidevice
- **Category**: `messaging`
- **Tags**: whatsapp,golang,multidevice,api,go-whatsapp

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir gowa && cd gowa
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/gowa/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/gowa/.env.example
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
| `gowa` | `aldinokemal2104/go-whatsapp-web-multidevice:v9.9.0` | `127.0.0.1:3000:3000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_GOWA` | `admin` | Default username. |
| `SERVICE_PASSWORD_GOWA` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `APP_DEBUG` | `false` | Default: `false`. |
| `APP_ACCOUNT_VALIDATION` | `false` | Default: `false`. |
| `WHATSAPP_WEBHOOK` | ``(empty)`` | Required configuration value (set before starting). |
| `WHATSAPP_WEBHOOK_SECRET` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
