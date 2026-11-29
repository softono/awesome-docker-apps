# Hoppscotch

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

The Open Source API Development Platform

- **Documentation**: https://docs.hoppscotch.io
- **Category**: `devtools`
- **Tags**: api, development, platform

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir hoppscotch-main && cd hoppscotch-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/hoppscotch-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/hoppscotch-main/.env.example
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
| `backend` | `hoppscotch/hoppscotch:2026.10.1` | `127.0.0.1:80:80` |
| `hoppscotch-db` | `postgres:15` | `-` |
| `db-migration` | `hoppscotch/hoppscotch:2026.10.1` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `VITE_ALLOWED_AUTH_PROVIDERS` | `GOOGLE,GITHUB,MICROSOFT,EMAIL` | Default: `GOOGLE,GITHUB,MICROSOFT,EMAIL`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `hoppscotch` | Default: `hoppscotch`. |
| `SERVICE_BASE64_DATAENCRYPTIONKEY` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_URL_HOPPSCOTCH` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `MAILER_USE_CUSTOM_CONFIGS` | `true` | Default: `true`. |
| `SERVICE_FQDN_HOPPSCOTCH` | `localhost` | Domain/hostname for the service. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
