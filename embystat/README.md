# Embystat

EmbyStat is a web analytics tool, designed to provide insight into website traffic and user behavior.

- **Documentation**: https://github.com/mregni/EmbyStat
- **Category**: `analytics`
- **Tags**: analytics, insights, statistics, web, traffic

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh embystat
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 embystat
   ```

2. **Start the service:**
   ```bash
   cd embystat
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `embystat` | `lscr.io/linuxserver/embystat:0.2.0` | `127.0.0.1:6555:6555` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
