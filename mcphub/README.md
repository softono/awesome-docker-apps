# Mcphub

MCPHub is a unified hub for centrally managing and dynamically orchestrating multiple MCP servers.

- **Documentation**: https://docs.mcphub.app/
- **Category**: `ai`
- **Tags**: ai,mcp,mcp-server,mcp-gateway,mcp-router,pgvector,postgresql

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh mcphub
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 mcphub
   ```

2. **Start the service:**
   ```bash
   cd mcphub
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `mcphub` | `samanhappy/mcphub:1.3.1` | `127.0.0.1:3000:3000` |
| `postgres` | `pgvector/pgvector:pg17` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_MCPHUB` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `mcphub` | Default: `mcphub`. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_64_JWT` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_REALBASE64_32_CREDENTIALS` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SMART_ROUTING_ENABLED` | `false` | Default: `false`. |
| `OPENAI_API_BASE_URL` | `https://api.openai.com/v1` | Default: `https://api.openai.com/v1`. |
| `OPENAI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `EMBEDDING_MODEL` | `text-embedding-3-small` | Default: `text-embedding-3-small`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
