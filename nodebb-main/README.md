# Nodebb

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

A next-generation discussion platform.

- **Documentation**: https://docs.nodebb.org/
- **Category**: `messaging`
- **Tags**: communication, forums, discussion

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh nodebb
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 nodebb
   ```

2. **Start the service:**
   ```bash
   cd nodebb
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `nodebb` | `ghcr.io/nodebb/nodebb:4.16.8` | `127.0.0.1:4567:4567` |
| `postgres` | `postgres:18.7-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
