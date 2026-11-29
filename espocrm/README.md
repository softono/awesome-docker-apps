# Espocrm

EspoCRM is a free and open-source CRM platform.

- **Documentation**: https://docs.espocrm.com
- **Category**: `productivity`
- **Tags**: crm, self-hosted, open-source, workflow, automation, project management

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir espocrm && cd espocrm
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/espocrm/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/espocrm/.env.example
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
