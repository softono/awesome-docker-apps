# Vaultwarden

Vaultwarden is a password manager that allows you to securely store and manage your passwords.

- **Documentation**: https://github.com/dani-garcia/vaultwarden
- **Category**: `auth`
- **Tags**: password manager, security

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir vaultwarden && cd vaultwarden
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/vaultwarden/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/vaultwarden/.env.example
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
| `vaultwarden` | `vaultwarden/server:1.37.5` | `127.0.0.1:8083:8083` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `VAULTWARDEN_URL` | `http://127.0.0.1:8083` | Public/local URL for the service. |
| `VAULTWARDEN_PORT` | `8083` | Local port mapping. |
| `VAULTWARDEN_DB_URL` | `sqlite:///data/db.sqlite3` | Default: `sqlite:///data/db.sqlite3`. |
| `VAULTWARDEN_ADMIN_TOKEN` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `VAULTWARDEN_SIGNUP_ALLOWED` | `true` | Default: `true`. |
| `PUSH_ENABLED` | `false` | Default: `false`. |
| `PUSH_SERVICE_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `PUSH_SERVICE_KEY` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
