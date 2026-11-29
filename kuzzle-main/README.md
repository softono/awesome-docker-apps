# Kuzzle

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Kuzzle is a generic backend offering the basic building blocks common to every application.

- **Documentation**: https://kuzzle.io
- **Category**: `backend`
- **Tags**: backend, api, realtime, websocket, mqtt, rest, sdk, iot, geofencing, low-code

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh kuzzle
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 kuzzle
   ```

2. **Start the service:**
   ```bash
   cd kuzzle
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `redis` | `redis:8-alpine` | `127.0.0.1:7512:7512` |
| `elasticsearch` | `kuzzleio/elasticsearch:7` | `-` |
| `kuzzle` | `kuzzleio/kuzzle:2.61.2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `DEBUG` | `kuzzle:cluster:sync` | Default: `kuzzle:cluster:sync`. |
| `DEBUG_DEPTH` | `0` | Default: `0`. |
| `DEBUG_MAX_ARRAY` | `100` | Default: `100`. |
| `DEBUG_EXPAND` | `off` | Default: `off`. |
| `DEBUG_COLORS` | `on` | Default: `on`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
