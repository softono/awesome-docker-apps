# Leantime

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Leantime is a goals focused project management system for non-project managers.

- **Documentation**: https://leantime.io
- **Category**: `productivity`
- **Tags**: project management,productivity,php,mysql,laravel,open source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh leantime
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 leantime
   ```

2. **Start the service:**
   ```bash
   cd leantime
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `leantime` | `leantime/leantime:3.15.0` | `127.0.0.1:8080:8080` |
| `mysql` | `mysql:8.4` | `-` |
| `redis` | `redis:7-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_LEANTIME` | `http://127.0.0.1:8080` | Public/local URL for the service. |
| `SERVICE_USER_MYSQLDB` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQLDB` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `DB_NAME` | `leantime-db` | Default: `leantime-db`. |
| `SERVICE_PASSWORD_64_SALT` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SESSION_EXPIRATION` | `28800` | Default: `28800`. |
| `USE_REDIS` | `true` | Default: `true`. |
| `REDIS_PORT` | `6379` | Default: `6379`. |
| `REDIS_SCHEME` | `tcp` | Default: `tcp`. |
| `SERVICE_PASSWORD_MYSQLROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
