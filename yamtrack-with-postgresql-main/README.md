# Yamtrack With Postgresql

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Yamtrack is a self hosted media tracker for movies, tv shows, anime, manga, video games and books.

- **Documentation**: https://github.com/FuzzyGrim/Yamtrack/wiki
- **Category**: `productivity`
- **Tags**: self-hosted, automation, tracker, media, movies, shows, anime, manga, games, books, comics

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh yamtrack-with-postgresql
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 yamtrack-with-postgresql
   ```

2. **Start the service:**
   ```bash
   cd yamtrack-with-postgresql
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `yamtrack` | `ghcr.io/fuzzygrim/yamtrack:0.26.3` | `127.0.0.1:8000:8000` |
| `postgres` | `postgres:16-alpine` | `-` |
| `redis` | `redis:8-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_YAMTRACK` | `http://127.0.0.1:8000` | Public/local URL for the service. |
| `TZ` | `Europe/Berlin` | Default: `Europe/Berlin`. |
| `SERVICE_PASSWORD_SECRET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `REGISTRATION_ENABLED` | `true` | Default: `true`. |
| `POSTGRESQL_DATABASE` | `yamtrack-db` | Default: `yamtrack-db`. |
| `SERVICE_USER_POSTGRESQL` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
