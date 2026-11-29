# Vvveb With Mariadb

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Powerful and easy to use cms to build websites, blogs or ecommerce stores.

- **Documentation**: https://docs.vvveb.com
- **Category**: `cms`
- **Tags**: cms, blog, content, management, ecommerce, page-builder, nocode, mysql, sqlite, pgsql

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh vvveb-with-mariadb
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 vvveb-with-mariadb
   ```

2. **Start the service:**
   ```bash
   cd vvveb-with-mariadb
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `vvveb` | `vvveb/vvvebcms:latest` | `127.0.0.1:80:80` |
| `mariadb` | `mariadb:11` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_VVVEB` | `admin` | Default username. |
| `SERVICE_PASSWORD_VVVEB` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MARIADB_DATABASE` | `vvveb` | Default: `vvveb`. |
| `SERVICE_PASSWORD_ROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
