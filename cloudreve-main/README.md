# Cloudreve

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

A self-hosted file management and sharing system.

- **Documentation**: https://docs.cloudreve.org/
- **Category**: `storage`
- **Tags**: file sharing,cloud storage,self-hosted,open-source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh cloudreve
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 cloudreve
   ```

2. **Start the service:**
   ```bash
   cd cloudreve
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `cloudreve` | `cloudreve/cloudreve:4.19.1` | `127.0.0.1:5212:5212` |
| `postgres` | `postgres:18-alpine` | `-` |
| `redis` | `redis:7-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `cloudreve-db` | Default: `cloudreve-db`. |
| `SERVICE_PASSWORD_REDIS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
