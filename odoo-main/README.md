# Odoo

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Odoo is a suite of open-source business apps that cover all your company needs.

- **Documentation**: https://www.odoo.com/
- **Category**: `productivity`
- **Tags**: business, apps, CRM, eCommerce, accounting, inventory, point of sale, project management, open-source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh odoo
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 odoo
   ```

2. **Start the service:**
   ```bash
   cd odoo
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `odoo` | `odoo:20` | `127.0.0.1:8069:8069` |
| `postgresql` | `postgres:16-alpine` | `-` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
