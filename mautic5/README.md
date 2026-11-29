# Mautic5

Mautic v5 Open Source Marketing Automation

- **Documentation**: https://www.mautic.org/
- **Category**: `analytics`
- **Tags**: php,mautic,marketing,automation,email,service,5,open,source,crm

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir mautic5 && cd mautic5
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/mautic5/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/mautic5/.env.example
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
| `mysql` | `mysql:8.4` | `127.0.0.1:80:80` |
| `rabbitmq` | `rabbitmq:3` | `-` |
| `mautic_web` | `mautic/mautic:7.2.2-apache` | `-` |
| `mautic_cron` | `mautic/mautic:7.2.2-apache` | `-` |
| `mautic_worker` | `mautic/mautic:7.2.2-apache` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_64_MYSQLROOT` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `MYSQL_DATABASE` | `mautic` | Default: `mautic`. |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_64_MYSQL` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `RABBITMQ_DEFAULT_VHOST` | `mautic` | Default: `mautic`. |
| `MAUTIC_LOAD_TEST_DATA` | `false` | Default: `false`. |
| `MAUTIC_RUN_MIGRATIONS` | `false` | Default: `false`. |
| `MYSQL_HOST` | `mysql` | Default: `mysql`. |
| `MYSQL_PORT` | `3306` | Default: `3306`. |
| `MAUTIC_MESSENGER_DSN_EMAIL` | `amqp://guest:guest@rabbitmq:5672/mautic/messages` | Default: `amqp://guest:guest@rabbitmq:5672/mautic/messages`. |
| `MAUTIC_MESSENGER_DSN_HIT` | `amqp://guest:guest@rabbitmq:5672/mautic/messages` | Default: `amqp://guest:guest@rabbitmq:5672/mautic/messages`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
