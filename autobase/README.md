# Autobase

Autobase for PostgreSQL® is an open-source alternative to cloud-managed databases (self-hosted DBaaS).

- **Documentation**: https://autobase.tech/docs/
- **Category**: `database`
- **Tags**: database, postgres, automation, self-hosted, dbaas

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir autobase && cd autobase
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/autobase/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/autobase/.env.example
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
   ./scripts/setup.sh autobase
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 autobase
   ```

2. **Start the service:**
   ```bash
   cd autobase
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `autobase` | `autobase/console_ui:2.12.0` | `127.0.0.1:80:80` |
| `autobase-db` | `autobase/console_db:2.12.0` | `-` |
| `autobase-api` | `autobase/console_api:2.12.0` | `-` |
| `dbdesk-studio` | `docker.io/bhavikagarwal2001/dbdesk-studio:0.1.5` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_UI` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_BASE64_ENCRYPTIONKEY` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `PG_CONSOLE_LOGGER_LEVEL` | `info` | Default: `info`. |
| `CORS_ORIGIN` | `*` | Default: `*`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
