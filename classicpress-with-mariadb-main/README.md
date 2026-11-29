# Classicpress With Mariadb

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

A lightweight, stable, instantly familiar free open-source content management system, based on WordPress without the block editor (Gutenberg).

- **Documentation**: https://www.classicpress.net/
- **Category**: `cms`
- **Tags**: cms, blog, content, management

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh classicpress-with-mariadb
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 classicpress-with-mariadb
   ```

2. **Start the service:**
   ```bash
   cd classicpress-with-mariadb
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `classicpress` | `classicpress/classicpress:2.7.4-php8.5-apache` | `127.0.0.1:80:80` |
| `mariadb` | `mariadb:11` | `-` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
