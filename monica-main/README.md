# Monica

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Monica is an open-source personal relationship manager that helps you organize your social life.

- **Documentation**: https://github.com/monicahq/docker
- **Category**: `productivity`
- **Tags**: crm, contacts, personal, relationship-manager, php, laravel

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh monica
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 monica
   ```

2. **Start the service:**
   ```bash
   cd monica
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `monica` | `monica:4.1.2-apache` | `127.0.0.1:80:80` |
| `monica-cron` | `monica:4.1.2-apache` | `-` |
| `mariadb` | `mariadb:11` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `MARIADB_DATABASE` | `monica` | Default: `monica`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
