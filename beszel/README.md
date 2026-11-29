# Beszel

A lightweight server resource monitoring hub with historical data, docker stats, and alerts.

- **Documentation**: https://github.com/henrygd/beszel?tab=readme-ov-file#getting-started
- **Category**: `monitoring`
- **Tags**: beszel,monitoring,server,stats,alerts

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh beszel
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 beszel
   ```

2. **Start the service:**
   ```bash
   cd beszel
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `beszel` | `henrygd/beszel:0.21.2` | `127.0.0.1:8090:8090` |
| `beszel-agent` | `henrygd/beszel-agent:0.21.2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `CONTAINER_DETAILS` | `true` | Default: `true`. |
| `SHARE_ALL_SYSTEMS` | `false` | Default: `false`. |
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
