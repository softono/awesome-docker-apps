# Mixpost

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Mixpost is a robust and versatile social media management software, designed to streamline social media operations and enhance content marketing strategies.

- **Documentation**: https://docs.mixpost.app/lite
- **Category**: `analytics`
- **Tags**: social media, marketing, content, management, automation, self-hosted

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh mixpost
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 mixpost
   ```

2. **Start the service:**
   ```bash
   cd mixpost
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `mixpost` | `inovector/mixpost:v2.6.0` | `127.0.0.1:80:80` |
| `mysql` | `mysql/mysql-server:8.0` | `-` |
| `redis` | `redis:8.10.3-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_BASE64_MIXPOST` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_URL_MIXPOST` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `MYSQL_DATABASE` | `mixpost_db` | Default: `mixpost_db`. |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SSL_EMAIL` | `user@example.com` | Default: `user@example.com`. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_MYSQLROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Included Files

- `etc/coolify-start.sh`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
