# Obsidian Livesync

Self-hosted sync backend for Obsidian LiveSync plugin using CouchDB

- **Documentation**: https://github.com/vrtmrz/obsidian-livesync/blob/main/docs/setup_own_server.md
- **Category**: `storage`
- **Tags**: obsidian,couchdb,sync,notes,markdown

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh obsidian-livesync
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 obsidian-livesync
   ```

2. **Start the service:**
   ```bash
   cd obsidian-livesync
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `couchdb` | `couchdb:3.5.3` | `127.0.0.1:5984:5984` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_COUCHDB` | `admin` | Default username. |
| `SERVICE_PASSWORD_64_COUCHDB` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `MAX_DOCUMENT_SIZE` | `52428800` | Default: `52428800`. |
| `MAX_HTTP_REQUEST_SIZE` | `67108864` | Default: `67108864`. |

## Included Files

- `local.ini`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
