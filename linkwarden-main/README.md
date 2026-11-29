# Linkwarden

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

A self-hostable collaborative bookmark manager to collect, organize, and preserve web pages.

- **Documentation**: https://docs.linkwarden.app/self-hosting/setup
- **Category**: `productivity`
- **Tags**: bookmarks,collaboration,archive,links,self-hosted

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh linkwarden
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 linkwarden
   ```

2. **Start the service:**
   ```bash
   cd linkwarden
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `linkwarden` | `ghcr.io/linkwarden/linkwarden:v2.17.0` | `127.0.0.1:3000:3000` |
| `postgresql` | `postgres:16-alpine` | `-` |
| `meilisearch` | `getmeili/meilisearch:v1.13.3` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_LINKWARDEN_3000` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_PASSWORD_LINKWARDENNEXTAUTH` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_MEILI` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `linkwarden` | Default: `linkwarden`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
