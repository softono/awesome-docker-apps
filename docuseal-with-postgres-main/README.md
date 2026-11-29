# Docuseal With Postgres

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Document Signing for Everyone free forever for individuals, extensible for businesses and developers. Open Source Alternative to DocuSign, PandaDoc and more.

- **Documentation**: https://www.docuseal.co/
- **Category**: `productivity`
- **Tags**: documentation

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh docuseal-with-postgres
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 docuseal-with-postgres
   ```

2. **Start the service:**
   ```bash
   cd docuseal-with-postgres
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `docuseal` | `docuseal/docuseal:3.3.6` | `127.0.0.1:3000:3000` |
| `postgresql` | `postgres:18-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_DOCUSEAL` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `POSTGRES_DB` | `docuseal` | Default: `docuseal`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
