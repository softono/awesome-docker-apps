# Classicpress With Mysql

A lightweight, stable, instantly familiar free open-source content management system, based on WordPress without the block editor (Gutenberg).

- **Documentation**: https://www.classicpress.net/
- **Category**: `cms`
- **Tags**: cms, blog, content, management

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh classicpress-with-mysql
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 classicpress-with-mysql
   ```

2. **Start the service:**
   ```bash
   cd classicpress-with-mysql
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `classicpress` | `classicpress/classicpress:2.7.4-php8.5-apache` | `127.0.0.1:80:80` |
| `mysql` | `mysql:8` | `-` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
