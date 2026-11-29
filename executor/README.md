# Executor

Self-hosted AI agent integrations and code execution server.

- **Documentation**: https://executor.sh/docs/hosted/docker
- **Category**: `development`
- **Tags**: executor,ai,agents,mcp,automation,development

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh executor
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 executor
   ```

2. **Start the service:**
   ```bash
   cd executor
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `executor` | `ghcr.io/rhyssullivan/executor-selfhost:${EXECUTOR_VERSION:-1.6.10}` | `127.0.0.1:4788:4788` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `EXECUTOR_VERSION` | `1.6.10` | Default: `1.6.10`. |
| `SERVICE_URL_EXECUTOR_4788` | `http://127.0.0.1:4788` | Public/local URL for the service. |
| `EXECUTOR_HOST` | `0.0.0.0` | Default: `0.0.0.0`. |
| `PORT` | `4788` | Default: `4788`. |
| `EXECUTOR_DB_PATH` | `/data/data.db` | Default: `/data/data.db`. |
| `EXECUTOR_ORG_NAME` | `Default` | Default: `Default`. |
| `EXECUTOR_ORG_SLUG` | `default` | Default: `default`. |
| `EXECUTOR_ALLOW_LOCAL_NETWORK` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
