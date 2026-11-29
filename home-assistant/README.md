# Home Assistant

Open source home automation that puts local control and privacy first.

- **Documentation**: https://www.home-assistant.io/installation/linux#docker-compose
- **Category**: `automation`
- **Tags**: home-automation,iot,smart-home,automation,domotics,mqtt,zigbee,zwave

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh home-assistant
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 home-assistant
   ```

2. **Start the service:**
   ```bash
   cd home-assistant
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `homeassistant` | `ghcr.io/home-assistant/home-assistant:2026.11.1` | `127.0.0.1:8123:8123` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `UTC` | Default: `UTC`. |

## Included Files

- `configuration.yaml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
