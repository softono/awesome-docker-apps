# Syncthing

Syncthing synchronizes files between two or more computers in real time.

- **Documentation**: https://syncthing.net/
- **Category**: `storage`
- **Tags**: filestorage, data, synchronization

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh syncthing
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 syncthing
   ```

2. **Start the service:**
   ```bash
   cd syncthing
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `syncthing` | `lscr.io/linuxserver/syncthing:2.1.7` | `22000:22000/tcp, 22000:22000/udp, 21027:21027/udp` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `Etc/UTC` | Default: `Etc/UTC`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
