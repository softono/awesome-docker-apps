# Browserless

A headless Chrome browser as a service.

- **Documentation**: https://docs.browserless.io/
- **Category**: `devtools`
- **Tags**: chrome,headless,browser,service

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh browserless
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 browserless
   ```

2. **Start the service:**
   ```bash
   cd browserless
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `browserless` | `ghcr.io/browserless/chromium:v2.63.1` | `127.0.0.1:3000:3000` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
