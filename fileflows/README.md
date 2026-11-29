# Fileflows

FileFlows can drastically reduce your files, up to 90%, saving you space and money. No need to buy more hard drives, just shrink your files and start saving.

- **Documentation**: https://fileflows.com/docs/
- **Category**: `media`
- **Tags**: media, transcode, convert, h265

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh fileflows
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 fileflows
   ```

2. **Start the service:**
   ```bash
   cd fileflows
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `fileflows` | `revenz/fileflows:26.10` | `127.0.0.1:5000:5000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `America/Toronto` | Default: `America/Toronto`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
