# Castopod

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `mariadb`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Castopod is a free & open-source hosting platform made for podcasters who want engage and interact with their audience.

- **Documentation**: https://docs.castopod.org/main/en/
- **Category**: `media`
- **Tags**: podcast, media, audio, video, streaming, hosting, platform, castopod

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh castopod
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 castopod
   ```

2. **Start the service:**
   ```bash
   cd castopod
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `castopod` | `castopod/castopod:1.15.6` | `127.0.0.1:8080:8080` |
| `mariadb` | `mariadb:12.1` | `-` |
| `redis` | `redis:8.4-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `CP_DISABLE_HTTPS` | `1` | Default: `1`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
