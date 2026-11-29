# Espocrm

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

EspoCRM is a free and open-source CRM platform.

- **Documentation**: https://docs.espocrm.com
- **Category**: `productivity`
- **Tags**: crm, self-hosted, open-source, workflow, automation, project management

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir espocrm-main && cd espocrm-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/espocrm-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/espocrm-main/.env.example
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
   ./scripts/setup.sh espocrm
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 espocrm
   ```

2. **Start the service:**
   ```bash
   cd espocrm
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `espocrm` | `espocrm/espocrm:10` | `127.0.0.1:80:80` |
| `espocrm-daemon` | `espocrm/espocrm:10` | `-` |
| `espocrm-websocket` | `espocrm/espocrm:10` | `-` |
| `espocrm-db` | `mariadb:12.3` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `ESPOCRM_ADMIN_USERNAME` | `admin` | Default: `admin`. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MARIADB_DATABASE` | `espocrm` | Default: `espocrm`. |
| `SERVICE_USER_MARIADB` | `mariadb` | Username for mariadb. |
| `SERVICE_PASSWORD_MARIADB` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_URL_ESPOCRM` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `SERVICE_PASSWORD_ROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
