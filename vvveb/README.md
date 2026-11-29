# Vvveb

Powerful and easy to use cms to build websites, blogs or ecommerce stores.

- **Documentation**: https://docs.vvveb.com
- **Category**: `cms`
- **Tags**: cms, blog, content, management, ecommerce, page-builder, nocode, mysql, sqlite, pgsql

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh vvveb
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 vvveb
   ```

2. **Start the service:**
   ```bash
   cd vvveb
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `vvveb` | `vvveb/vvvebcms:latest` | `127.0.0.1:80:80` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
