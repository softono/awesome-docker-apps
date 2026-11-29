# Mattermost

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Mattermost is an open source, self-hosted Slack-alternative.

- **Documentation**: https://docs.mattermost.com
- **Category**: `messaging`
- **Tags**: mattermost,slack,alternative

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh mattermost
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 mattermost
   ```

2. **Start the service:**
   ```bash
   cd mattermost
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `mattermost` | `mattermost/mattermost-team-edition:10.11.26` | `127.0.0.1:8065:8065` |
| `postgres` | `postgres:18-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_MATTERMOST` | `http://127.0.0.1:8065` | Public/local URL for the service. |
| `TZ` | `UTC` | Default: `UTC`. |
| `POSTGRES_DB` | `mattermost` | Default: `mattermost`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
