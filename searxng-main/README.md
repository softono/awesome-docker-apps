# Searxng

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

SearXNG is a free internet metasearch engine which aggregates results from more than 70 search services.

- **Documentation**: https://docs.searxng.org
- **Category**: `search`
- **Tags**: search, google, engine, images, documents, rss, proxy, news, web, api

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh searxng
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 searxng
   ```

2. **Start the service:**
   ```bash
   cd searxng
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `searxng` | `searxng/searxng:2026.11.15-2d500cb6b` | `127.0.0.1:8080:8080` |
| `valkey` | `valkey/valkey:9-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `INSTANCE_NAME` | `coolify` | Default: `coolify`. |
| `SERVICE_URL_SEARXNG_8080` | `http://127.0.0.1:8080` | Public/local URL for the service. |
| `SEARXNG_BIND_ADDRESS` | `0.0.0.0` | Default: `0.0.0.0`. |
| `SERVICE_PASSWORD_SEARXNGSECRET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Included Files

- `settings.yml`
- `limiter.toml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
