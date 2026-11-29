# Transmission

Fast, easy, and free BitTorrent client.

- **Documentation**: https://docs.linuxserver.io/images/docker-transmission/
- **Category**: `media`
- **Tags**: bittorrent, torrent, peer-to-peer

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh transmission
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 transmission
   ```

2. **Start the service:**
   ```bash
   cd transmission
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `transmission` | `lscr.io/linuxserver/transmission:4.1.4` | `127.0.0.1:9091:9091` |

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
