# Rocketchat

Self-hosted, secure and highly customizable open-source communication platform for organizations with sophisticated security and privacy concerns.

- **Documentation**: https://github.com/RocketChat/Rocket.Chat
- **Category**: `messaging`
- **Tags**: rocketchat,chat,communication,privacy,mongodb,open,source

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh rocketchat
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 rocketchat
   ```

2. **Start the service:**
   ```bash
   cd rocketchat
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `rocketchat` | `registry.rocket.chat/rocketchat/rocket.chat:9.0.0` | `127.0.0.1:3000:3000` |
| `mongodb` | `mongo:8.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `MONGODB_ADVERTISED_HOSTNAME` | `mongodb` | Default: `mongodb`. |
| `MONGODB_INITIAL_PRIMARY_PORT_NUMBER` | `27017` | Default: `27017`. |
| `MONGODB_DATABASE` | `rocketchat` | Default: `rocketchat`. |
| `MONGODB_REPLICA_SET_NAME` | `rs0` | Default: `rs0`. |
| `MAIL_URL` | `test@example.com` | Default: `test@example.com`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
