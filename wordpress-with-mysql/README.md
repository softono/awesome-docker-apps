# Wordpress With Mysql

WordPress is open source software you can use to create a beautiful website, blog, or app.

- **Documentation**: https://wordpress.org
- **Category**: `cms`
- **Tags**: cms, blog, content, management, mysql

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh wordpress-with-mysql
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 wordpress-with-mysql
   ```

2. **Start the service:**
   ```bash
   cd wordpress-with-mysql
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `wordpress` | `wordpress:7.1.4` | `127.0.0.1:80:80` |
| `mysql` | `mysql:8` | `-` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
