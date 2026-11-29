# Glpi

GLPI (Gestionnaire Libre de Parc Informatique) is a free, open-source IT Service Management (ITSM) platform used for IT asset management, helpdesk, and service desk operations.

- **Documentation**: https://help.glpi-project.org/documentation
- **Category**: `helpdesk`
- **Tags**: helpdesk, ticketing, support, open-source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh glpi
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 glpi
   ```

2. **Start the service:**
   ```bash
   cd glpi
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `glpi` | `glpi/glpi:12` | `127.0.0.1:80:80` |
| `glpi-db` | `mysql:8` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `MYSQL_DATABASE` | `glpi-db` | Default: `glpi-db`. |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_ROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
