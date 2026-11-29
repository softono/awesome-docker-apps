# Gowa

Golang WhatsApp - Built with Go for efficient memory use

- **Documentation**: https://github.com/aldinokemal/go-whatsapp-web-multidevice
- **Category**: `messaging`
- **Tags**: whatsapp,golang,multidevice,api,go-whatsapp

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh gowa
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 gowa
   ```

2. **Start the service:**
   ```bash
   cd gowa
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `gowa` | `aldinokemal2104/go-whatsapp-web-multidevice:v9.9.0` | `127.0.0.1:3000:3000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_GOWA` | `admin` | Default username. |
| `SERVICE_PASSWORD_GOWA` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `APP_DEBUG` | `false` | Default: `false`. |
| `APP_ACCOUNT_VALIDATION` | `false` | Default: `false`. |
| `WHATSAPP_WEBHOOK` | ``(empty)`` | Required configuration value (set before starting). |
| `WHATSAPP_WEBHOOK_SECRET` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
