# Imgcompress

Offline image compression, conversion, and AI background removal for Docker homelabs.

- **Documentation**: https://imgcompress.karimzouine.com
- **Category**: `media`
- **Tags**: compress,photo,server,metadata

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh imgcompress
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 imgcompress
   ```

2. **Start the service:**
   ```bash
   cd imgcompress
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `imgcompress` | `karimz1/imgcompress:1.0.0` | `127.0.0.1:5000:5000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `DISABLE_LOGO` | `false` | Default: `false`. |
| `DISABLE_STORAGE_MANAGEMENT` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
