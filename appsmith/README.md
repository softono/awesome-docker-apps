# Appsmith

A low-code application platform for building internal tools.

- **Documentation**: https://appsmith.com
- **Category**: `productivity`
- **Tags**: lowcode, nocode, no, low, platform

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh appsmith
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 appsmith
   ```

2. **Start the service:**
   ```bash
   cd appsmith
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `appsmith` | `index.docker.io/appsmith/appsmith-ce:v2.7.0` | `127.0.0.1:80:80` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `APPSMITH_MAIL_ENABLED` | `false` | Default: `false`. |
| `APPSMITH_DISABLE_TELEMETRY` | `false` | Default: `false`. |
| `APPSMITH_DISABLE_INTERCOM` | `true` | Default: `true`. |
| `APPSMITH_SENTRY_DSN` | ``(empty)`` | Required configuration value (set before starting). |
| `APPSMITH_SMART_LOOK_ID` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
