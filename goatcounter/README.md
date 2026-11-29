# Goatcounter

Lightweight web analytics platform.

- **Documentation**: https://www.goatcounter.com/help
- **Category**: `analytics`
- **Tags**: analytics, insights, privacy

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh goatcounter
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 goatcounter
   ```

2. **Start the service:**
   ```bash
   cd goatcounter
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `goatcounter` | `arp242/goatcounter:2.7` | `127.0.0.1:8080:8080` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
