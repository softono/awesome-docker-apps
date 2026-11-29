# Glances

An Eye on your system

- **Documentation**: https://nicolargo.github.io/glances/
- **Category**: `monitoring`
- **Tags**: monitoring tool python cross platform

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh glances
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 glances
   ```

2. **Start the service:**
   ```bash
   cd glances
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `glances` | `nicolargo/glances:4.5.9` | `127.0.0.1:61208:61208` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
