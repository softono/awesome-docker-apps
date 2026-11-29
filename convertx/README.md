# Convertx

A self-hosted online file converter. Supports over a thousand different formats.

- **Documentation**: https://github.com/C4illin/ConvertX
- **Category**: `backend`
- **Tags**: converter,file,documents,files,directories

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh convertx
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 convertx
   ```

2. **Start the service:**
   ```bash
   cd convertx
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `convertx` | `ghcr.io/c4illin/convertx:v0.20.0` | `127.0.0.1:3000:3000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `ACCOUNT_REGISTRATION` | `false` | Default: `false`. |
| `HTTP_ALLOWED` | `true` | Default: `true`. |
| `ALLOW_UNAUTHENTICATED` | `false` | Default: `false`. |
| `AUTO_DELETE_EVERY_N_HOURS` | `24` | Default: `24`. |
| `SERVICE_PASSWORD_CONVERTXJWTSECRET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
