# Ryot

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Roll your own tracker! Ryot is a self-hosted platform for tracking various aspects of life such as media consumption, fitness activities, and more.

- **Documentation**: https://github.com/ignisda/ryot
- **Category**: `productivity`
- **Tags**: rss, reader, self-hosted, automation, tracker, media, fitness

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh ryot
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 ryot
   ```

2. **Start the service:**
   ```bash
   cd ryot
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `ryot` | `ignisda/ryot:v10.5.8` | `127.0.0.1:8000:8000` |
| `postgresql` | `postgres:18-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `ryot-db` | Default: `ryot-db`. |
| `SERVICE_PASSWORD_64_RYOT` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `TZ` | `Europe/Amsterdam` | Default: `Europe/Amsterdam`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
