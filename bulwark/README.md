# Bulwark

Modern webmail platform

- **Documentation**: https://bulwarkmail.org/docs
- **Category**: `Mail`
- **Tags**: mail,webmail,jmap,email,messaging

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh bulwark
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 bulwark
   ```

2. **Start the service:**
   ```bash
   cd bulwark
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `bulwark` | `ghcr.io/bulwarkmail/webmail:v1.21.2` | `127.0.0.1:3000:3000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `JMAP_SERVER_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_HEX_64_BULWARK` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
