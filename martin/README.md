# Martin

Martin is a tile server able to generate and serve vector tiles on the fly from large PostGIS databases, PMTiles (local or remote), and MBTiles files, allowing multiple tile sources to be dynamically combined into one.

- **Documentation**: https://maplibre.org/martin/introduction.html/
- **Category**: `backend`
- **Tags**: postgis, vector, tiles

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh martin
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 martin
   ```

2. **Start the service:**
   ```bash
   cd martin
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `martin` | `ghcr.io/maplibre/martin:1.16.1` | `127.0.0.1:3000:3000` |
| `postgresql` | `postgis/postgis:16-3.4-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_MARTIN` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `martin-db` | Default: `martin-db`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
