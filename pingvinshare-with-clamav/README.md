# Pingvinshare With Clamav

A self-hosted file sharing platform that combines lightness and beauty, perfect for seamless and efficient file sharing.

- **Documentation**: https://github.com/stonith404/pingvin-share
- **Category**: `storage`
- **Tags**: self-hosted, file-sharing, files, cloud, sharing

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh pingvinshare-with-clamav
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 pingvinshare-with-clamav
   ```

2. **Start the service:**
   ```bash
   cd pingvinshare-with-clamav
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `pingvinshare` | `ghcr.io/stonith404/pingvin-share:v1.13.0` | `127.0.0.1:3000:3000` |
| `clamav` | `clamav/clamav:1.5.4` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TRUST_PROXY` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
