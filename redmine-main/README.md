# Redmine

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Redmine is a flexible project management web application.

- **Documentation**: https://www.redmine.org/
- **Category**: `productivity`
- **Tags**: redmine,project management

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir redmine-main && cd redmine-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/redmine-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/redmine-main/.env.example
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
   ./scripts/setup.sh redmine
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 redmine
   ```

2. **Start the service:**
   ```bash
   cd redmine
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `redmine` | `redmine:7-alpine` | `127.0.0.1:3000:3000` |
| `postgresql` | `postgres:17-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_64_REDMINE` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_64_POSTGRES` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `POSTGRES_DATABASE` | `redmine-db` | Default: `redmine-db`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
