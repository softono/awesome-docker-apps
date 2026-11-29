# Cap Captcha

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

The self-hosted CAPTCHA for the modern web.

- **Documentation**: https://capjs.js.org/guide/
- **Category**: `security`
- **Tags**: captcha,security,privacy,proof-of-work

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh cap-captcha
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 cap-captcha
   ```

2. **Start the service:**
   ```bash
   cd cap-captcha
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `cap` | `tiago2/cap:4.0.15` | `127.0.0.1:3000:3000` |
| `valkey` | `valkey/valkey:9-alpine` | `-` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
