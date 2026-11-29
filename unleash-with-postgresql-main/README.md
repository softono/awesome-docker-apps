# Unleash With Postgresql

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Open source feature flag management for enterprises.

- **Documentation**: https://docs.getunleash.io
- **Category**: `devtools`
- **Tags**: unleash,feature flags,feature toggles,ab testing,open source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh unleash-with-postgresql
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 unleash-with-postgresql
   ```

2. **Start the service:**
   ```bash
   cd unleash-with-postgresql
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `unleash` | `unleashorg/unleash-server:8.3.1` | `127.0.0.1:4242:4242` |
| `postgres` | `postgres:15` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_UNLEASH` | `http://127.0.0.1:4242` | Public/local URL for the service. |
| `SERVICE_PASSWORD_UNLEASH` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
