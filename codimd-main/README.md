# Codimd

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Realtime collaborative markdown notes on all platforms

- **Documentation**: https://hackmd.io/c/codimd-documentation
- **Category**: `productivity`
- **Tags**: markdown, md, editor, opensource, collaborative, realtime-collaboration, notes

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh codimd
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 codimd
   ```

2. **Start the service:**
   ```bash
   cd codimd
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `codimd` | `nabo.codimd.dev/hackmdio/hackmd:2.6.1` | `127.0.0.1:3000:3000` |
| `postgres` | `postgres:16-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_FQDN_CODIMD` | `localhost` | Domain/hostname for the service. |
| `CMD_PROTOCOL_USESSL` | `true` | Default: `true`. |
| `SERVICE_PASSWORD_SESSIONSECRET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `CMD_USECDN` | `false` | Default: `false`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `codimd-db` | Default: `codimd-db`. |
| `CMD_EMAIL` | `true` | Default: `true`. |
| `CMD_ALLOW_EMAIL_REGISTER` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
