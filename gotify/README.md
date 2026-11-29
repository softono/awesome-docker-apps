# Gotify

Gotify is an open-source self-hosted notification server.

- **Documentation**: https://gotify.net/docs/install
- **Category**: `messaging`
- **Tags**: productivity,notification,collaboration

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir gotify && cd gotify
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/gotify/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/gotify/.env.example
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
