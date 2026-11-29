# Unleash Without Database

Open source feature flag management for enterprises.

- **Documentation**: https://docs.getunleash.io
- **Category**: `devtools`
- **Tags**: unleash,feature flags,feature toggles,ab testing,open source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh unleash-without-database
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 unleash-without-database
   ```

2. **Start the service:**
   ```bash
   cd unleash-without-database
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `unleash` | `unleashorg/unleash-server:8.3.1` | `127.0.0.1:4242:4242` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_UNLEASH` | `http://127.0.0.1:4242` | Public/local URL for the service. |
| `SERVICE_PASSWORD_UNLEASH` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `DATABASE_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `DATABASE_SSL` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
