# Gotify

Gotify is an open-source self-hosted notification server.

- **Documentation**: https://gotify.net/docs/install
- **Category**: `messaging`
- **Tags**: productivity,notification,collaboration

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh gotify
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 gotify
   ```

2. **Start the service:**
   ```bash
   cd gotify
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `gotify` | `gotify/server:3.1.1` | `127.0.0.1:80:80` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `GOTIFY_USERNAME` | `admin` | Default: `admin`. |
| `SERVICE_PASSWORD_GOTIFY` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `GOTIFY_DATABASE_DIALECT` | `sqlite3` | Default: `sqlite3`. |
| `GOTIFY_DATABASE_CONNECTION` | `data/gotify.db` | Default: `data/gotify.db`. |
| `GOTIFY_PASSSTRENGTH` | `10` | Default: `10`. |
| `GOTIFY_UPLOADEDIMAGESDIR` | `data/images` | Default: `data/images`. |
| `GOTIFY_PLUGINSDIR` | `data/plugins` | Default: `data/plugins`. |
| `GOTIFY_SERVER_PORT` | `80` | Default: `80`. |
| `GOTIFY_REGISTRATION` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
