# Immich

Self-hosted photo and video management solution.

- **Documentation**: https://immich.app/docs/overview/introduction
- **Category**: `media`
- **Tags**: photo,video,management,server,cloud,storage,sharing,metadata,face,recognition

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh immich
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 immich
   ```

2. **Start the service:**
   ```bash
   cd immich
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `immich` | `ghcr.io/immich-app/immich-server:${IMMICH_VERSION:-v3.4.1}` | `127.0.0.1:2283:2283` |
| `immich-machine-learning` | `ghcr.io/immich-app/immich-machine-learning:${IMMICH_VERSION:-v3.4.1}` | `-` |
| `redis` | `valkey/valkey:9-alpine` | `-` |
| `database` | `ghcr.io/immich-app/postgres:14-vectorchord0.4.3-pgvectors0.2.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `IMMICH_VERSION` | `v3.4.1` | Default: `v3.4.1`. |
| `DB_DATABASE_NAME` | `immich` | Default: `immich`. |
| `TZ` | `Etc/UTC` | Default: `Etc/UTC`. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `DB_STORAGE_TYPE` | `SSD` | Default: `SSD`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
