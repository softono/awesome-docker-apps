# Faraday

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Faraday is a powerful, open-source, web-based vulnerability management tool.

- **Documentation**: https://faradaysec.com/
- **Category**: `security`
- **Tags**: vulnerability, management, tool

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh faraday
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 faraday
   ```

2. **Start the service:**
   ```bash
   cd faraday
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `postgresql` | `postgres:18.7` | `127.0.0.1:5985:5985` |
| `redis` | `redis:8.10.3-alpine` | `-` |
| `faraday` | `faradaysec/faraday:5.25.4` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_POSTGRESQL` | `postgres` | Username for postgres. |
| `POSTGRES_DB` | `faraday` | Default: `faraday`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
