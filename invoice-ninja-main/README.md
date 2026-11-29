# Invoice Ninja

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

The leading open-source invoicing platform

- **Documentation**: https://invoiceninja.github.io/selfhost.html
- **Category**: `finance`
- **Tags**: invoicing, billing, accounting, finance, self-hosted

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir invoice-ninja-main && cd invoice-ninja-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/invoice-ninja-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/invoice-ninja-main/.env.example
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
| `invoice-ninja` | `invoiceninja/invoiceninja:5` | `127.0.0.1:9000:9000` |
| `mariadb` | `mariadb:11` | `-` |
| `redis` | `redis:7.4-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `APP_NAME` | `"Invoice Ninja"` | Default: `"Invoice Ninja"`. |
| `APP_ENV` | `production` | Default: `production`. |
| `SERVICE_URL_INVOICENINJA` | `http://127.0.0.1:9000` | Public/local URL for the service. |
| `SERVICE_REALBASE64_INVOICENINJA` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `APP_DEBUG` | `false` | Default: `false`. |
| `REQUIRE_HTTPS` | `false` | Default: `false`. |
| `PHANTOMJS_PDF_GENERATION` | `false` | Default: `false`. |
| `PDF_GENERATOR` | `hosted_ninja` | Default: `hosted_ninja`. |
| `TRUSTED_PROXIES` | `*` | Default: `*`. |
| `QUEUE_CONNECTION` | `redis` | Default: `redis`. |
| `REDIS_HOST` | `redis` | Default: `redis`. |
| `SERVICE_PASSWORD_REDIS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `REDIS_PORT` | `6379` | Default: `6379`. |
| `DB_HOST` | `mariadb` | Default: `mariadb`. |
| `DB_PORT` | `3306` | Default: `3306`. |
| `DB_DATABASE` | `invoiceninja` | Default: `invoiceninja`. |
| `SERVICE_USER_MARIADB` | `mariadb` | Username for mariadb. |
| `SERVICE_PASSWORD_MARIADB` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `IN_USER_EMAIL` | `admin@example.com` | Default: `admin@example.com`. |
| `SERVICE_PASSWORD_INVOICENINJAUSER` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MAIL_MAILER` | `log` | Default: `log`. |
| `MAIL_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_ENCRYPTION` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_FROM_ADDRESS` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_FROM_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_ACCESS_KEY_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_SECRET_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_DEFAULT_REGION` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_BUCKET` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `NORDIGEN_SECRET_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `NORDIGEN_SECRET_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SCOUT_DRIVER` | ``(empty)`` | Required configuration value (set before starting). |
| `LICENSE_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_PASSWORD_MARIADBROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Included Files

- `supervisord.conf`
- `php.ini`
- `php-cli.ini`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
