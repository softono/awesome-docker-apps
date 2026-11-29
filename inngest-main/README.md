# Inngest

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Durable workflow engine for background jobs, queues and scheduled tasks.

- **Documentation**: https://www.inngest.com/docs/self-hosting
- **Category**: `automation`
- **Tags**: queue, workflow, jobs, events, background, automation

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh inngest
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 inngest
   ```

2. **Start the service:**
   ```bash
   cd inngest
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `inngest` | `inngest/inngest:v1.53.0` | `127.0.0.1:8288:8288` |
| `postgres` | `postgres:17` | `-` |
| `redis` | `redis:7-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_HEX_32_EVENTKEY` | `generate_random_key:hex\|32` | Auto-generated 32-character hex key. |
| `SERVICE_HEX_32_SIGNINGKEY` | `generate_random_key:hex\|32` | Auto-generated 32-character hex key. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
