# Meilisearch

MeiliSearch is a powerful, fast, easy to use and deploy search engine.

- **Documentation**: https://www.meilisearch.com
- **Category**: `search`
- **Tags**: search,engine,fulltext,full,text,meilisearch

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh meilisearch
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 meilisearch
   ```

2. **Start the service:**
   ```bash
   cd meilisearch
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `meilisearch` | `getmeili/meilisearch:v1.57.0` | `127.0.0.1:7700:7700` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `MEILI_NO_ANALYTICS` | `true` | Default: `true`. |
| `MEILI_ENV` | `production` | Default: `production`. |
| `SERVICE_PASSWORD_MEILISEARCH` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
