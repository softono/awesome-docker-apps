# Soketi

Soketi is your simple, fast, and resilient open-source WebSockets server.

- **Documentation**: https://docs.soketi.app
- **Category**: `messaging`
- **Tags**: websockets,open,source,messaging

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh soketi
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 soketi
   ```

2. **Start the service:**
   ```bash
   cd soketi
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `soketi` | `quay.io/soketi/soketi:1.6-16-debian` | `127.0.0.1:6001:6001` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `DEBUG` | `0` | Default: `0`. |
| `SERVICE_USER_SOKETI` | `admin` | Default username. |
| `SERVICE_REALBASE64_64_SOKETIKEY` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `SERVICE_REALBASE64_64_SOKETISECRET` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `SOKETI_PUSHER_SCHEME` | `https` | Default: `https`. |
| `DEFAULT_APP_ENABLE_CLIENT_MESSAGES` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
