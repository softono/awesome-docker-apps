# Mautic5

Mautic v5 Open Source Marketing Automation

- **Documentation**: https://www.mautic.org/
- **Category**: `analytics`
- **Tags**: php,mautic,marketing,automation,email,service,5,open,source,crm

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh mautic5
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 mautic5
   ```

2. **Start the service:**
   ```bash
   cd mautic5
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
