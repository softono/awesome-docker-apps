# Nextcloud With Postgres

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

NextCloud is a self-hosted, open-source platform that provides file storage, collaboration, and communication tools for seamless data management.

- **Documentation**: https://docs.nextcloud.com
- **Category**: `storage`
- **Tags**: cloud, collaboration, communication, filestorage, data

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh nextcloud-with-postgres
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 nextcloud-with-postgres
   ```

2. **Start the service:**
   ```bash
   cd nextcloud-with-postgres
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `nextcloud` | `lscr.io/linuxserver/nextcloud:35.0.3` | `127.0.0.1:80:80` |
| `nextcloud-db` | `postgres:18-alpine` | `-` |
| `redis` | `redis:7.4-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `Europe/Paris` | Default: `Europe/Paris`. |
| `POSTGRES_DB` | `nextcloud` | Default: `nextcloud`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
