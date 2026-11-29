# Mcphub

MCPHub is a unified hub for centrally managing and dynamically orchestrating multiple MCP servers.

- **Documentation**: https://docs.mcphub.app/
- **Category**: `ai`
- **Tags**: ai,mcp,mcp-server,mcp-gateway,mcp-router,pgvector,postgresql

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir mcphub && cd mcphub
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/mcphub/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/mcphub/.env.example
   ```

2. **Configure `.env`:**

   **Option A: Automated (Recommended)** — Download and run the setup script to create `.env` and automatically generate secure random values for any `generate_random_key:<type>|<length>` placeholders (`alnum`, `hex`, or `base64`):

   **Linux / macOS / Git Bash:**
   ```bash
   curl -fsSL -o setup.sh https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.sh
   chmod +x setup.sh
   ./setup.sh
   ```

   **Windows (PowerShell):**
   ```powershell
   curl.exe -fsSL -o setup.ps1 https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.ps1
   .\setup.ps1
   ```

   **Option B: Manual** — Copy `.env.example` to `.env` and replace any `generate_random_key:<type>|<length>` placeholders manually (for example using `openssl rand -hex 16`):
   ```bash
   cp .env.example .env
   ```

   Open `.env` and customize any domains, ports, or credentials as needed.

3. **Start the service:**
   ```bash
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
