# Vikunja With Postgresql

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

The open-source, self-hostable to-do app. Organize everything, on all platforms.

- **Documentation**: https://vikunja.io
- **Category**: `productivity`
- **Tags**: productivity,todo

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh vikunja-with-postgresql
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 vikunja-with-postgresql
   ```

2. **Start the service:**
   ```bash
   cd vikunja-with-postgresql
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `vikunja` | `vikunja/vikunja:2.8.0` | `127.0.0.1:3456:3456` |
| `postgresql` | `postgres:18-alpine` | `-` |
| `init` | `busybox:1.38.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_POSTGRESQL` | `postgres` | Username for postgres. |
| `POSTGRESQL_DATABASE` | `vikunja` | Default: `vikunja`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
