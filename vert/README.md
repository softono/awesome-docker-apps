# Vert

The next-generation file converter. Open source, fully local and free forever.

- **Documentation**: https://github.com/VERT-sh/VERT
- **Category**: `devtools`
- **Tags**: converter,file,documents,files,ffmpeg,wasm

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh vert
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 vert
   ```

2. **Start the service:**
   ```bash
   cd vert
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `vert` | `ghcr.io/vert-sh/vert:latest` | `127.0.0.1:80:80` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_VERT_80` | `http://127.0.0.1:80` | Public/local URL for the service. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
