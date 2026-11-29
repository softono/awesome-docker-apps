# Librespeed

Self-hosted lightweight Speed Test.

- **Documentation**: https://github.com/librespeed/speedtest
- **Category**: `devtools`
- **Tags**: speedtest, internet-speed

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh librespeed
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 librespeed
   ```

2. **Start the service:**
   ```bash
   cd librespeed
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `librespeed` | `ghcr.io/librespeed/speedtest:6.3.1` | `127.0.0.1:82:82` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
