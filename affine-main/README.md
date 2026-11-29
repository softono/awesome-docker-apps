# Affine

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Affine is an open-source, all-in-one workspace and OS for knowledge management, a Notion/Miro alternative.

- **Documentation**: https://docs.affine.pro/docs/self-host-affine
- **Category**: `productivity`
- **Tags**: knowledge-management,notion,miro,workspace

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh affine
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 affine
   ```

2. **Start the service:**
   ```bash
   cd affine
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `affine` | `ghcr.io/toeverything/affine:0.27.4` | `127.0.0.1:3010:3010` |
| `affine_migration` | `ghcr.io/toeverything/affine:${AFFINE_REVISION:-0.27.4}` | `-` |
| `redis` | `redis:8.10.3` | `-` |
| `postgres` | `pgvector/pgvector:0.8.7-pg16` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `affine` | Default: `affine`. |
| `MAILER_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `MAILER_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `MAILER_USER` | ``(empty)`` | Required configuration value (set before starting). |
| `MAILER_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `MAILER_SENDER` | ``(empty)`` | Required configuration value (set before starting). |
| `COPILOT_FAL_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `COPILOT_PERPLEXITY_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `COPILOT_OPENAI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `AFFINE_REVISION` | `0.27.4` | Default: `0.27.4`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
