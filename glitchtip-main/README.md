# Glitchtip

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

GlitchTip is a error tracking system.

- **Documentation**: https://glitchtip.com
- **Category**: `monitoring`
- **Tags**: error, tracking, sentry

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh glitchtip
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 glitchtip
   ```

2. **Start the service:**
   ```bash
   cd glitchtip
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `postgres` | `postgres:16-alpine` | `127.0.0.1:8000:8000` |
| `redis` | `redis:8.10.3` | `-` |
| `web` | `glitchtip/glitchtip:7.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRESQL` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRESQL_DATABASE` | `glitchtip` | Default: `glitchtip`. |
| `EMAIL_URL` | `consolemail://` | Default: `consolemail://`. |
| `SERVICE_URL_GLITCHTIP` | `http://127.0.0.1:8000` | Public/local URL for the service. |
| `DEFAULT_FROM_EMAIL` | `test@example.com` | Default: `test@example.com`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
