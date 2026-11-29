# Mosquitto

Mosquitto is lightweight and suitable for use on all devices, from low-power single-board computers to full servers.

- **Documentation**: https://mosquitto.org/documentation/
- **Category**: `messaging`
- **Tags**: mosquitto, mqtt, open-source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh mosquitto
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 mosquitto
   ```

2. **Start the service:**
   ```bash
   cd mosquitto
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `mosquitto` | `eclipse-mosquitto:2.1.2-alpine` | `8883:8883` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_MOSQUITTO` | `admin` | Default username. |
| `SERVICE_PASSWORD_MOSQUITTO` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `REQUIRE_CERTIFICATE` | `false` | Default: `false`. |
| `ALLOW_ANONYMOUS` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
