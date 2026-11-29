# Vaultwarden

Vaultwarden is a password manager that allows you to securely store and manage your passwords.

- **Documentation**: https://github.com/dani-garcia/vaultwarden
- **Category**: `auth`
- **Tags**: password manager, security

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir vaultwarden && cd vaultwarden
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/vaultwarden/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/vaultwarden/.env.example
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
   ./scripts/setup.sh vaultwarden
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 vaultwarden
   ```

2. **Start the service:**
   ```bash
   cd vaultwarden
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `vaultwarden` | `vaultwarden/server:1.37.5` | `127.0.0.1:80:80` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_VAULTWARDEN` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `VAULTWARDEN_DB_URL` | `sqlite:///data/db.sqlite3` | Default: `sqlite:///data/db.sqlite3`. |
| `SIGNUP_ALLOWED` | `true` | Default: `true`. |
| `SERVICE_PASSWORD_64_ADMIN` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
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
