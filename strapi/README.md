# Strapi

Open-source headless CMS to build powerful APIs with built-in content management.

- **Documentation**: https://docs.strapi.io/
- **Category**: `backend`
- **Tags**: cms, headless, mysql, api

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh strapi
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 strapi
   ```

2. **Start the service:**
   ```bash
   cd strapi
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `strapi` | `elestio/strapi-production:v5.62.0` | `127.0.0.1:1337:1337` |
| `postgresql` | `elestio/postgres:16` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `POSTGRESQL_DATABASE` | `strapi` | Default: `strapi`. |
| `STRAPI_TELEMETRY_DISABLED` | `true` | Default: `true`. |
| `STRAPI_LICENSE` | ``(empty)`` | Required configuration value (set before starting). |
| `NODE_ENV` | `development` | Default: `development`. |
| `BROWSER` | `true` | Default: `true`. |
| `STRAPI_PLUGIN_I18N_INIT_LOCALE_CODE` | `en` | Default: `en`. |
| `STRAPI_ENFORCE_SOURCEMAPS` | `false` | Default: `false`. |
| `FAST_REFRESH` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
