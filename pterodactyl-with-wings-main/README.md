# Pterodactyl With Wings

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Pterodactyl is a free, open-source game server management panel

- **Documentation**: https://pterodactyl.io/
- **Category**: `media`
- **Tags**: game, game server, management, panel, minecraft

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh pterodactyl-with-wings
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 pterodactyl-with-wings
   ```

2. **Start the service:**
   ```bash
   cd pterodactyl-with-wings
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `mariadb` | `mariadb:11.8` | `-` |
| `redis` | `redis:8.10.3-alpine` | `-` |
| `pterodactyl` | `ghcr.io/pterodactyl/panel:v1.15.2` | `-` |
| `wings` | `ghcr.io/pterodactyl/wings:v1.13.5` | `2022:2022` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `ADMIN_EMAIL` | `admin@example.com` | Default: `admin@example.com`. |
| `SERVICE_USER_ADMIN` | `admin` | Default username. |
| `ADMIN_FIRSTNAME` | `Admin` | Default: `Admin`. |
| `ADMIN_LASTNAME` | `User` | Default: `User`. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `PTERODACTYL_HTTPS` | `false` | Default: `false`. |
| `TIMEZONE` | `UTC` | Default: `UTC`. |
| `APP_SERVICE_AUTHOR` | `author@example.com` | Default: `author@example.com`. |
| `LOG_LEVEL` | `debug` | Default: `debug`. |

## Included Files

- `etc/entrypoint.sh`
- `etc/config.yml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
