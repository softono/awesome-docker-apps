# Wings

The server control plane for Pterodactyl Panel. Written from the ground-up with security, speed, and stability in mind.

- **Documentation**: https://pterodactyl.io/
- **Category**: `devtools`
- **Tags**: game, game server, management, panel, minecraft

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh wings
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 wings
   ```

2. **Start the service:**
   ```bash
   cd wings
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `wings` | `ghcr.io/pterodactyl/wings:v1.13.5` | `2022:2022` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TIMEZONE` | `UTC` | Default: `UTC`. |

## Included Files

- `etc/config.yml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
