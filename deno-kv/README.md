# Deno Kv

The Denoland key-value database

- **Documentation**: https://docs.deno.com/deploy/kv/manual/
- **Category**: `database`
- **Tags**: deno, kv, key-value, database

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh deno-kv
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 deno-kv
   ```

2. **Start the service:**
   ```bash
   cd deno-kv
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `denokv` | `ghcr.io/denoland/denokv:0.14.0` | `127.0.0.1:4512:4512` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_DENOKV` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `COOLIFY_VOLUME_APP` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
