# Mailpit

Email & SMTP testing tool with API for developers

- **Documentation**: https://mailpit.axllent.org/docs/
- **Category**: `email`
- **Tags**: mailpit,email,testing,smtp

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh mailpit
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 mailpit
   ```

2. **Start the service:**
   ```bash
   cd mailpit
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `mailpit` | `axllent/mailpit:v1.33.1` | `1025:1025` |

## Included Files

- `htpasswd`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
