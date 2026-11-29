# Peppermint

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Open source helpdesk solution designed to enhance the user experience for teams currently utilizing costly software alternatives

- **Documentation**: https://docs.peppermint.sh/
- **Category**: `productivity`
- **Tags**: helpdesk, open-source, peppermint, postgres

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh peppermint
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 peppermint
   ```

2. **Start the service:**
   ```bash
   cd peppermint
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `postgres` | `postgres:16-alpine` | `127.0.0.1:3000:3000` |
| `peppermint` | `pepperlabs/peppermint:latest` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `peppermint-db` | Default: `peppermint-db`. |
| `SERVICE_PASSWORD_PEPPERMINT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_URL_PEPPERMINT_5003` | `http://127.0.0.1:5003` | Public/local URL for the service. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
