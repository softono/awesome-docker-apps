# Proxyscotch

A simple proxy server created for https://hoppscotch.io - CORS proxy

- **Documentation**: https://github.com/hoppscotch/proxyscotch
- **Category**: `proxy`
- **Tags**: proxy,hoppscotch,cors

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh proxyscotch
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 proxyscotch
   ```

2. **Start the service:**
   ```bash
   cd proxyscotch
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `proxyscotch` | `hoppscotch/proxyscotch:v0.1.4` | `127.0.0.1:9159:9159` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_TOKEN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `ALLOWED_ORIGINS` | `*` | Default: `*`. |
| `BANNED_OUTPUTS` | ``(empty)`` | Required configuration value (set before starting). |
| `BANNED_DESTS` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
