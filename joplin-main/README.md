# Joplin

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Self-hosted sync server for Joplin

- **Documentation**: https://github.com/laurent22/joplin/blob/dev/packages/server/README.md
- **Category**: `productivity`
- **Tags**: joplin

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh joplin
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 joplin
   ```

2. **Start the service:**
   ```bash
   cd joplin
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `postgres` | `postgres:16` | `127.0.0.1:22300:22300` |
| `joplin` | `joplin/server:3.7.5` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_64_POSTGRES` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_URL_JOPLIN` | `http://127.0.0.1:22300` | Public/local URL for the service. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
