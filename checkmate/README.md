# Checkmate

An open source server and websites monitoring application

- **Documentation**: https://docs.checkmate.so/
- **Category**: `monitoring`
- **Tags**: monitoring,server,uptime,healthcheck

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh checkmate
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 checkmate
   ```

2. **Start the service:**
   ```bash
   cd checkmate
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `checkmate` | `ghcr.io/bluewave-labs/checkmate-backend-mono-multiarch:v3.9.2` | `127.0.0.1:52345:52345` |
| `mongodb` | `ghcr.io/bluewave-labs/checkmate-mongo:v3.9.2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_CHECKMATE` | `http://127.0.0.1:52345` | Public/local URL for the service. |
| `SERVICE_PASSWORD_64_JWT` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
