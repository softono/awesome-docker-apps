# Cap

Cap is the open source alternative to Loom. Lightweight, powerful, and cross-platform. Record and share in seconds.

- **Documentation**: https://cap.so
- **Category**: `media`
- **Tags**: cap,loom,open,source,low,code

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh cap
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 cap
   ```

2. **Start the service:**
   ```bash
   cd cap
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `cap-web` | `ghcr.io/capsoftware/cap-web:latest` | `127.0.0.1:3000:3000` |
| `cap-db` | `mysql:8.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `MYSQL_DATABASE` | `planetscale` | Default: `planetscale`. |
| `SERVICE_URL_CAP` | `http://127.0.0.1:5679` | Public/local URL for the service. |
| `SERVICE_PASSWORD_64_DATABASEENCRYPTIONKEY` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_PASSWORD_64_NEXTAUTHSECRET` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `CAP_AWS_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `CAP_AWS_SECRET_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `CAP_AWS_BUCKET` | ``(empty)`` | Required configuration value (set before starting). |
| `CAP_AWS_REGION` | ``(empty)`` | Required configuration value (set before starting). |
| `S3_PUBLIC_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `S3_INTERNAL_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `S3_PATH_STYLE` | `true` | Default: `true`. |
| `CAP_AWS_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_MYSQLROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MYSQL_ALLOW_EMPTY_PASSWORD` | `yes` | Default: `yes`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
