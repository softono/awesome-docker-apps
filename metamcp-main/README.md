# Metamcp

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

MCP Aggregator, Orchestrator, Middleware, Gateway in one app

- **Documentation**: https://github.com/metatool-ai/metamcp
- **Category**: `mcp`
- **Tags**: mcp, ai, sse, aggregator, orchestrator, middleware

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh metamcp
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 metamcp
   ```

2. **Start the service:**
   ```bash
   cd metamcp
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `app` | `ghcr.io/metatool-ai/metamcp:2.4` | `127.0.0.1:12008:12008` |
| `postgres` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `POSTGRES_HOST` | `postgres` | Default: `postgres`. |
| `POSTGRES_PORT` | `5432` | Default: `5432`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `metamcp_db` | Default: `metamcp_db`. |
| `SERVICE_URL_METAMCP` | `http://127.0.0.1:12008` | Public/local URL for the service. |
| `SERVICE_PASSWORD_AUTH` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `TRANSFORM_LOCALHOST_TO_DOCKER_INTERNAL` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
