# Duplicati

Duplicati is a backup solution, allowing you to make scheduled backups with encryption.

- **Documentation**: https://duplicati.readthedocs.io
- **Category**: `storage`
- **Tags**: backup, encryption

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh duplicati
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 duplicati
   ```

2. **Start the service:**
   ```bash
   cd duplicati
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `duplicati` | `lscr.io/linuxserver/duplicati:v2.4.1.0_stable_2026-10-29-ls318` | `127.0.0.1:8200:8200` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `Europe/London` | Default: `Europe/London`. |
| `SERVICE_PASSWORD_ENCRYPT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_WEB` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
