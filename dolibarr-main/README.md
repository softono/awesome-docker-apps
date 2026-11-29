# Dolibarr

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Dolibarr is a modern software package to manage your organization's activity (contacts, quotes, invoices, orders, stocks, agenda, hr, expense reports, accountancy, ecm, manufacturing, ...).

- **Documentation**: https://www.dolibarr.org/documentation-home.php
- **Category**: `productivity`
- **Tags**: crm,ERP

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir dolibarr-main && cd dolibarr-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/dolibarr-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/dolibarr-main/.env.example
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
| `dolibarr` | `dolibarr/dolibarr:24.0.2` | `127.0.0.1:80:80` |
| `mariadb` | `mariadb:13.0.2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `WWW_USER_ID` | `1000` | Default: `1000`. |
| `WWW_GROUP_ID` | `1000` | Default: `1000`. |
| `MYSQL_DATABASE` | `dolibarr-db` | Default: `dolibarr-db`. |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_URL_DOLIBARR` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `SERVICE_USER_DOLIBARR` | `admin` | Default username. |
| `SERVICE_PASSWORD_DOLIBARR` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `DOLI_CRON` | `0` | Default: `0`. |
| `DOLI_INIT_DEMO` | `0` | Default: `0`. |
| `DOLI_COMPANY_NAME` | `MyBigCompany` | Default: `MyBigCompany`. |
| `SERVICE_PASSWORD_ROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
