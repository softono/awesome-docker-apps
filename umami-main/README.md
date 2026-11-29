# Umami

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Umami is web analytics platform which provides insights into visitor behavior without compromising user privacy.

- **Documentation**: https://umami.is
- **Category**: `analytics`
- **Tags**: analytics, insights, privacy

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh umami
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 umami
   ```

2. **Start the service:**
   ```bash
   cd umami
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `umami` | `ghcr.io/umami-software/umami:3.5.0` | `127.0.0.1:3000:3000` |
| `postgresql` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `POSTGRES_DB` | `umami` | Default: `umami`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
