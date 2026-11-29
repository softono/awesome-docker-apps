# Plunk

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Plunk, The Open-Source Email Platform for AWS

- **Documentation**: https://docs.useplunk.com/self-hosting/introduction
- **Category**: `email`
- **Tags**: plunk,email,automation,aws,ses

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh plunk
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 plunk
   ```

2. **Start the service:**
   ```bash
   cd plunk
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `plunk` | `ghcr.io/useplunk/plunk:0.18.0` | `127.0.0.1:3000:3000` |
| `plunk-api` | `alpine/socat:1.8.1.3` | `-` |
| `postgresql` | `postgres:16-alpine` | `-` |
| `redis` | `redis:7.4-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `plunk` | Default: `plunk`. |
| `SERVICE_PASSWORD_64_JWTSECRET` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_FQDN_API` | `localhost` | Domain/hostname for the service. |
| `SERVICE_URL_API` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_FQDN_PLUNK` | `localhost` | Domain/hostname for the service. |
| `SERVICE_URL_PLUNK` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `AWS_SES_REGION` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_SES_ACCESS_KEY_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_SES_SECRET_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SES_CONFIGURATION_SET` | `plunk-configuration-set` | Default: `plunk-configuration-set`. |
| `DISABLE_SIGNUPS` | `false` | Default: `false`. |
| `AUTO_PROJECT_DISABLE` | `false` | Default: `false`. |
| `S3_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `S3_ACCESS_KEY_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `S3_ACCESS_KEY_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `S3_BUCKET` | `uploads` | Default: `uploads`. |
| `S3_PUBLIC_URL` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
