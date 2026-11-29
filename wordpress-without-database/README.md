# Wordpress Without Database

WordPress is open source software you can use to create a beautiful website, blog, or app.

- **Documentation**: https://wordpress.org
- **Category**: `cms`
- **Tags**: cms, blog, content, management

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh wordpress-without-database
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 wordpress-without-database
   ```

2. **Start the service:**
   ```bash
   cd wordpress-without-database
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `wordpress` | `wordpress:7.1.4` | `127.0.0.1:80:80` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
