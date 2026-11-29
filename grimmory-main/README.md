# Grimmory

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Grimmory is a self-hosted application for managing your entire book collection in one place. Organize, read, annotate, sync across devices, and share without relying on third-party services.

- **Documentation**: https://github.com/grimmory-tools/grimmory
- **Tags**: books,ebooks,library,reader

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh grimmory
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 grimmory
   ```

2. **Start the service:**
   ```bash
   cd grimmory
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `grimmory` | `grimmory/grimmory:v3.5.0` | `127.0.0.1:80:80` |
| `mariadb` | `mariadb:12` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `GRIMMORY_USER_ID` | `0` | Default: `0`. |
| `GRIMMORY_GROUP_ID` | `0` | Default: `0`. |
| `TZ` | `UTC` | Default: `UTC`. |
| `MARIADB_DATABASE` | `grimmory-db` | Default: `grimmory-db`. |
| `SERVICE_USER_MARIADB` | `mariadb` | Username for mariadb. |
| `SERVICE_PASSWORD_MARIADB` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_MARIADBROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
