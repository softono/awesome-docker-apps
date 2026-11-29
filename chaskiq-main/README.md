# Chaskiq

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Chaskiq is an messaging platform for marketing, support & sales

- **Documentation**: https://chaskiq.io
- **Category**: `helpdesk`
- **Tags**: chaskiq,messaging,chat,marketing,support,sales,open,source,rails,redis,postgresql,sidekiq

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh chaskiq
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 chaskiq
   ```

2. **Start the service:**
   ```bash
   cd chaskiq
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `chaskiq` | `chaskiq/chaskiq:latest` | `127.0.0.1:3000:3000` |
| `sidekiq` | `chaskiq/chaskiq:latest` | `-` |
| `postgresql` | `postgres:14-alpine` | `-` |
| `redis` | `redis:6-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `POSTGRES_DB` | `chaskiq` | Default: `chaskiq`. |
| `SERVICE_URL_CHASKIQ` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_FQDN_CHASKIQ` | `localhost` | Domain/hostname for the service. |
| `AWS_ACCESS_KEY_ID` | ``(empty)`` | Optional configuration value. |
| `AWS_SECRET_ACCESS_KEY` | ``(empty)`` | Optional configuration value. |
| `AWS_S3_BUCKET` | ``(empty)`` | Optional configuration value. |
| `AWS_S3_REGION` | ``(empty)`` | Optional configuration value. |
| `ADMIN_EMAIL` | `admin@example` | Default: `admin@example`. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `DEFAULT_SENDER_EMAIL` | `admin@example` | Default: `admin@example`. |
| `ACTIVE_STORAGE_SERVICE` | `local` | Default: `local`. |
| `SMTP_DELIVERY_METHOD` | ``(empty)`` | Optional configuration value. |
| `SMTP_ADDRESS` | ``(empty)`` | Optional configuration value. |
| `SMTP_USERNAME` | ``(empty)`` | Optional configuration value. |
| `SMTP_PASSWORD` | ``(empty)`` | Optional configuration value. |
| `CHASKIQ_APPSTORE_TOKEN` | ``(empty)`` | Optional configuration value. |

## Included Files

- `entrypoint.sh`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
