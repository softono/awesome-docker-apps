# Karakeep

A self-hostable bookmark-everything app (links, notes and images) with AI-based automatic tagging and full text search

- **Documentation**: https://docs.karakeep.app/
- **Category**: `productivity`
- **Tags**: media,read-it-later,pocket-alternative,omnivore-alternative,instapaper-alternative

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh karakeep
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 karakeep
   ```

2. **Start the service:**
   ```bash
   cd karakeep
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `web` | `ghcr.io/karakeep-app/karakeep:0.35.0` | `127.0.0.1:3000:3000` |
| `chrome` | `ghcr.io/karakeep-app/karakeep-chrome:157.0.8103.78-r1` | `-` |
| `meilisearch` | `getmeili/meilisearch:v1.55.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_KARAKEEP` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_PASSWORD_KARAKEEPNEXTAUTH` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_MEILI` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_OPENAI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_DISABLE_SIGNUPS` | `false` | Default: `false`. |
| `MEILI_NO_ANALYTICS` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
