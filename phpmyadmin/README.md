# Phpmyadmin

phpMyAdmin is a web-based database management tool for administering your MySQL and MariaDB databases through a user-friendly interface.

- **Documentation**: https://phpmyadmin.net
- **Category**: `database`
- **Tags**: database management

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh phpmyadmin
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 phpmyadmin
   ```

2. **Start the service:**
   ```bash
   cd phpmyadmin
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `phpmyadmin` | `lscr.io/linuxserver/phpmyadmin:5.2.3` | `127.0.0.1:80:80` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
