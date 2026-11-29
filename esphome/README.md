# Esphome

Smart Home Made Simple.

- **Documentation**: https://esphome.io/guides/getting_started_command_line/
- **Category**: `automation`
- **Tags**: home, smart, assistant, microcontroller

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh esphome
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 esphome
   ```

2. **Start the service:**
   ```bash
   cd esphome
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `esphome` | `ghcr.io/esphome/esphome:2026.10.2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_ADMIN` | `admin` | Default username. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
