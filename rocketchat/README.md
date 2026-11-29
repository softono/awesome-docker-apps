# Rocketchat

Self-hosted, secure and highly customizable open-source communication platform for organizations with sophisticated security and privacy concerns.

- **Documentation**: https://github.com/RocketChat/Rocket.Chat
- **Category**: `messaging`
- **Tags**: rocketchat,chat,communication,privacy,mongodb,open,source

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir rocketchat && cd rocketchat
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/rocketchat/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/rocketchat/.env.example
   ```

2. **Configure `.env`:**

   **Option A: Automated (Recommended)** — Download and run the setup script to create `.env` and automatically generate secure random values for any `generate_random_key:<type>|<length>` placeholders (`alnum`, `hex`, or `base64`):

   **Linux / macOS / Git Bash:**
   ```bash
   curl -fsSL -o setup.sh https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.sh
   chmod +x setup.sh
   ./setup.sh
   ```

   **Windows (PowerShell):**
   ```powershell
   curl.exe -fsSL -o setup.ps1 https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.ps1
   .\setup.ps1
   ```

   **Option B: Manual** — Copy `.env.example` to `.env` and replace any `generate_random_key:<type>|<length>` placeholders manually (for example using `openssl rand -hex 16`):
   ```bash
   cp .env.example .env
   ```

   Open `.env` and customize any domains, ports, or credentials as needed.

3. **Start the service:**
   ```bash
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
