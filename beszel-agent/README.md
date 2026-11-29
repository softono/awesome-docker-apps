# Beszel Agent

Monitoring agent for Beszel

- **Documentation**: https://www.beszel.dev/guide/agent-installation
- **Category**: `monitoring`
- **Tags**: beszel,monitoring,server,stats,alerts

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh beszel-agent
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 beszel-agent
   ```

2. **Start the service:**
   ```bash
   cd beszel-agent
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `beszel-agent` | `henrygd/beszel-agent:0.21.2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `LISTEN` | `/beszel_socket/beszel.sock` | Default: `/beszel_socket/beszel.sock`. |
| `HUB_URL` | `$SERVICE_URL_BESZEL` | Default: `$SERVICE_URL_BESZEL`. |
| `TOKEN` | ``(empty)`` | Required configuration value (set before starting). |
| `KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `DISABLE_SSH` | `false` | Default: `false`. |
| `LOG_LEVEL` | `warn` | Default: `warn`. |
| `SKIP_GPU` | `false` | Default: `false`. |
| `SYSTEM_NAME` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
