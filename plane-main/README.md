# Plane

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

The open source project management tool

- **Documentation**: https://docs.plane.so/self-hosting/methods/docker-compose
- **Category**: `productivity`
- **Tags**: plane,project-management,tool,open,source,api,nextjs,redis,postgresql,django,pm

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir plane-main && cd plane-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/plane-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/plane-main/.env.example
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
| `proxy` | `makeplane/plane-proxy:${APP_RELEASE:-v1.4.3}` | `127.0.0.1:80:80` |
| `web` | `makeplane/plane-frontend:${APP_RELEASE:-v1.4.3}` | `-` |
| `space` | `makeplane/plane-space:${APP_RELEASE:-v1.4.3}` | `-` |
| `admin` | `makeplane/plane-admin:${APP_RELEASE:-v1.4.3}` | `-` |
| `live` | `makeplane/plane-live:${APP_RELEASE:-v1.4.3}` | `-` |
| `api` | `makeplane/plane-backend:${APP_RELEASE:-v1.4.3}` | `-` |
| `worker` | `makeplane/plane-backend:${APP_RELEASE:-v1.4.3}` | `-` |
| `beat-worker` | `makeplane/plane-backend:${APP_RELEASE:-v1.4.3}` | `-` |
| `migrator` | `makeplane/plane-backend:${APP_RELEASE:-v1.4.3}` | `-` |
| `plane-db` | `postgres:15.7-alpine` | `-` |
| `plane-redis` | `valkey/valkey:7.2.11-alpine` | `-` |
| `plane-mq` | `rabbitmq:3.13.6-management-alpine` | `-` |
| `plane-minio` | `pgsty/silo:RELEASE.2026-10-15T00-00-00Z` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `REDIS_HOST` | `plane-redis` | Default: `plane-redis`. |
| `REDIS_PORT` | `6379` | Default: `6379`. |
| `REDIS_URL` | `redis://plane-redis:6379/` | Default: `redis://plane-redis:6379/`. |
| `AWS_REGION` | ``(empty)`` | Optional configuration value. |
| `AWS_S3_ENDPOINT_URL` | `http://plane-minio:9000` | Default: `http://plane-minio:9000`. |
| `AWS_S3_BUCKET_NAME` | `uploads` | Default: `uploads`. |
| `SERVICE_URL_PLANE` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `FILE_SIZE_LIMIT` | `5242880` | Default: `5242880`. |
| `SITE_ADDRESS` | `:80` | Default: `:80`. |
| `RABBITMQ_PORT` | `5672` | Default: `5672`. |
| `SERVICE_USER_RABBITMQ` | `rabbitmq` | Username for rabbitmq. |
| `SERVICE_PASSWORD_RABBITMQ` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `RABBITMQ_VHOST` | `plane` | Default: `plane`. |
| `API_BASE_URL` | `http://api:8000` | Default: `http://api:8000`. |
| `APP_RELEASE` | `v1.4.3` | Default: `v1.4.3`. |
| `DEBUG` | `0` | Default: `0`. |
| `CORS_ALLOWED_ORIGINS` | `http://localhost` | Default: `http://localhost`. |
| `GUNICORN_WORKERS` | `1` | Default: `1`. |
| `USE_MINIO` | `1` | Default: `1`. |
| `API_KEY_RATE_LIMIT` | `60/minute` | Default: `60/minute`. |
| `MINIO_ENDPOINT_SSL` | `0` | Default: `0`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
