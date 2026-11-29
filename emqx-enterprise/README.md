# Emqx Enterprise

Open-source MQTT broker for IoT, IIoT, and connected vehicles.

- **Documentation**: https://www.emqx.io/docs/en/latest/deploy/install-docker.html
- **Category**: `Networking`
- **Tags**: mqtt,broker,iot,messaging,emqx,iiot

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh emqx-enterprise
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 emqx-enterprise
   ```

2. **Start the service:**
   ```bash
   cd emqx-enterprise
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `emqx` | `emqx/emqx-enterprise:6.3.3` | `1883:1883, 8083:8083, 8084:8084, 8883:8883` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_EMQX` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
