# Organizr

Homelab Services Organizer

- **Documentation**: https://docs.organizr.app/
- **Category**: `productivity`
- **Tags**: tool

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh organizr
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 organizr
   ```

2. **Start the service:**
   ```bash
   cd organizr
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `organizr` | `organizr/organizr:latest` | `127.0.0.1:80:80` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `branch` | `v2-master` | Default: `v2-master`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
