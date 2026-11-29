# Libretranslate

Free and open-source machine translation API, entirely self-hosted.

- **Documentation**: https://libretranslate.com/docs/
- **Category**: `ai`
- **Tags**: translate, api

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh libretranslate
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 libretranslate
   ```

2. **Start the service:**
   ```bash
   cd libretranslate
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `libretranslate` | `libretranslate/libretranslate:v1.9.6` | `127.0.0.1:5000:5000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `LT_SSL` | `true` | Default: `true`. |
| `LT_UPDATE_MODELS` | `true` | Default: `true`. |
| `LT_LOAD_ONLY` | `en,es,fr,de,ja` | Default: `en,es,fr,de,ja`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
