# Coder

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Coder is an open-source platform for creating and managing cloud development environments on your infrastructure, with the tools and IDEs your developers already love.

- **Documentation**: https://coder.com/docs
- **Category**: `devtools`
- **Tags**: coder,development,environment,self-hosted,postgres

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh coder
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 coder
   ```

2. **Start the service:**
   ```bash
   cd coder
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `coder` | `ghcr.io/coder/coder:v2.39.1` | `127.0.0.1:7080:7080` |
| `coder-database` | `postgres:17.12-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `coder-db` | Default: `coder-db`. |
| `SERVICE_URL_CODER` | `http://127.0.0.1:7080` | Public/local URL for the service. |
| `POSTGRES_USER` | `username` | Default: `username`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
