# Chibisafe

A beautiful and performant vault to save all your files in the cloud.

- **Documentation**: https://chibisafe.app/docs/intro
- **Category**: `storage`
- **Tags**: storage,file-sharing,upload,sharing

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh chibisafe
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 chibisafe
   ```

2. **Start the service:**
   ```bash
   cd chibisafe
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `chibisafe` | `chibisafe/chibisafe:v6.7.0` | `127.0.0.1:80:80` |
| `chibisafe-server` | `chibisafe/chibisafe-server:v6.7.0` | `-` |
| `caddy` | `caddy:2-alpine` | `-` |

## Included Files

- `Caddyfile`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
