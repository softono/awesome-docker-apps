# Strapi

Open-source headless CMS to build powerful APIs with built-in content management.

- **Documentation**: https://docs.strapi.io/
- **Category**: `backend`
- **Tags**: cms, headless, mysql, api

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir strapi && cd strapi
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/strapi/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/strapi/.env.example
   ```

2. **Configure `.env`:**
   ```bash
   cp .env.example .env
   ```
   Open `.env` and customize domains, ports, or credentials. If the file contains any `generate_random_key:<type>|<length>` placeholders, replace them with your own secure random values (for example using `openssl rand -hex 16`).

3. **Start the service:**
   ```bash
   docker compose up -d
   ```

### Method 2: Clone the Full Repository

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
