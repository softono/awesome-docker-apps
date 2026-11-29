# Celld

Self-hosted, distributed Durable Objects powered by Deno.

- **Documentation**: https://celld.dev/docs
- **Category**: `backend`
- **Tags**: deno, durable-objects, workers, sqlite, distributed, backend, serverless

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh celld
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 celld
   ```

2. **Start the service:**
   ```bash
   cd celld
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `celld` | `ghcr.io/denoland/celld:${CELLD_VERSION:-v0.6.3}` | `127.0.0.1:8080:8080` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `CELLD_VERSION` | `v0.6.3` | Default: `v0.6.3`. |
| `CELLD_BUCKET` | ``(empty)`` | Required configuration value (set before starting). |
| `S3_ENDPOINT` | ``(empty)`` | Optional configuration value. |
| `AWS_REGION` | `us-east-1` | Default: `us-east-1`. |
| `AWS_ACCESS_KEY_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_SECRET_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_SESSION_TOKEN` | ``(empty)`` | Optional configuration value. |
| `RUST_LOG` | `info` | Default: `info`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
