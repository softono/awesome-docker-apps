# Rivet Engine

Build and scale stateful workloads with long-lived processes

- **Documentation**: https://www.rivet.dev/docs
- **Category**: `development`
- **Tags**: stateful, actors, realtime, backend, serverless, postgresql

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh rivet-engine
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 rivet-engine
   ```

2. **Start the service:**
   ```bash
   cd rivet-engine
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `rivet-engine` | `rivetdev/engine:3.1.1` | `127.0.0.1:6420:6420` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_BASE64_TOKEN` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
