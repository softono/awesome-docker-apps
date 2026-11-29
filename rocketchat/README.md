# Rocketchat

Self-hosted, secure and highly customizable open-source communication platform for organizations with sophisticated security and privacy concerns.

- **Documentation**: https://github.com/RocketChat/Rocket.Chat
- **Category**: `messaging`
- **Tags**: rocketchat,chat,communication,privacy,mongodb,open,source

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir rocketchat && cd rocketchat
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/rocketchat/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/rocketchat/.env.example
   ```

2. **Configure `.env`:**
   ```bash
   cp .env.example .env
   ```
   Open `.env` and customize domains, ports, or credentials. If the file contains any `generate_random_key:<type>|<length>` placeholders, replace them with your own secure random values (for example using `openssl rand -hex 16`).

3. **Start the service:**
   ```bash
   docker compose up -d
   ```

### Method 2: Clone the Full Repository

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
