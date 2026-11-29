# N8N With Postgresql

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

n8n is an extendable workflow automation tool.

- **Documentation**: https://n8n.io
- **Category**: `automation`
- **Tags**: n8n,workflow,automation,open,source,low,code

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh n8n-with-postgresql
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 n8n-with-postgresql
   ```

2. **Start the service:**
   ```bash
   cd n8n-with-postgresql
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `n8n` | `n8nio/n8n:2.47.7` | `127.0.0.1:5678:5678` |
| `task-runners` | `n8nio/runners:2.47.7` | `-` |
| `postgresql` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_N8N` | `http://127.0.0.1:5678` | Public/local URL for the service. |
| `N8N_PROTOCOL` | `https` | Default: `https`. |
| `GENERIC_TIMEZONE` | `UTC` | Default: `UTC`. |
| `TZ` | `UTC` | Default: `UTC`. |
| `POSTGRES_DB` | `n8n` | Default: `n8n`. |
| `N8N_RUNNERS_BROKER_LISTEN_ADDRESS` | `0.0.0.0` | Default: `0.0.0.0`. |
| `N8N_RUNNERS_BROKER_PORT` | `5679` | Default: `5679`. |
| `N8N_NATIVE_PYTHON_RUNNER` | `true` | Default: `true`. |
| `N8N_RUNNERS_MAX_CONCURRENCY` | `5` | Default: `5`. |
| `N8N_BLOCK_ENV_ACCESS_IN_NODE` | `true` | Default: `true`. |
| `N8N_GIT_NODE_DISABLE_BARE_REPOS` | `true` | Default: `true`. |
| `N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS` | `true` | Default: `true`. |
| `N8N_PROXY_HOPS` | `1` | Default: `1`. |
| `N8N_SKIP_AUTH_ON_OAUTH_CALLBACK` | `false` | Default: `false`. |
| `N8N_RUNNERS_TASK_BROKER_URI` | `http://n8n:5679` | Default: `http://n8n:5679`. |
| `N8N_RUNNERS_AUTO_SHUTDOWN_TIMEOUT` | `15` | Default: `15`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
