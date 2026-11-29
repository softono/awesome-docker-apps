# Simstudio

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Open source platform for building and running AI agents.

- **Documentation**: https://docs.sim.ai
- **Category**: `ai`
- **Tags**: ai,agents,automation,workflows,postgresql

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh simstudio
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 simstudio
   ```

2. **Start the service:**
   ```bash
   cd simstudio
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `simstudio` | `ghcr.io/simstudioai/simstudio:v0.9.66` | `127.0.0.1:3000:3000` |
| `gateway` | `caddy:2.11.9-alpine` | `-` |
| `realtime` | `ghcr.io/simstudioai/realtime:v0.9.66` | `-` |
| `redis` | `redis:7.4.12-alpine` | `-` |
| `migrations` | `ghcr.io/simstudioai/migrations:v0.9.66` | `-` |
| `cron` | `ghcr.io/simstudioai/cron:v0.9.66` | `-` |
| `db` | `pgvector/pgvector:0.8.7-pg17` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `simstudio` | Default: `simstudio`. |
| `SERVICE_URL_SIMSTUDIO` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `TRUSTED_ORIGINS` | ``(empty)`` | Optional configuration value. |
| `SERVICE_HEX_64_BETTERAUTHSECRET` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `SERVICE_HEX_64_ENCRYPTIONKEY` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `API_ENCRYPTION_KEY` | ``(empty)`` | Optional configuration value. |
| `SERVICE_HEX_64_INTERNALAPISECRET` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `SERVICE_HEX_64_CRONSECRET` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `REDIS_URL` | `redis://redis:6379` | Default: `redis://redis:6379`. |
| `COPILOT_API_KEY` | ``(empty)`` | Optional configuration value. |
| `SIM_AGENT_API_URL` | ``(empty)`` | Optional configuration value. |
| `OLLAMA_URL` | `http://localhost:11434` | Default: `http://localhost:11434`. |
| `SOCKET_SERVER_URL` | `http://realtime:3002` | Default: `http://realtime:3002`. |
| `NEXT_PUBLIC_SOCKET_URL` | ``(empty)`` | Optional configuration value. |
| `ADMISSION_GATE_MAX_INFLIGHT` | `500` | Default: `500`. |
| `TZ` | `UTC` | Default: `UTC`. |

## Included Files

- `Caddyfile`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
