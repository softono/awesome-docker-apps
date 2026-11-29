# Openwa

Free, open source, self-hosted WhatsApp API gateway with bundled dashboard.

- **Documentation**: https://github.com/rmyndharis/OpenWA
- **Category**: `messaging`
- **Tags**: whatsapp,api,gateway,messaging,automation,webhooks,open,source

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir openwa && cd openwa
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/openwa/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/openwa/.env.example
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
   ./scripts/setup.sh openwa
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 openwa
   ```

2. **Start the service:**
   ```bash
   cd openwa
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `openwa` | `ghcr.io/rmyndharis/openwa:0.30.3` | `127.0.0.1:2785:2785` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `OPENWA_PIDS_LIMIT` | `2048` | Default: `2048`. |
| `OPENWA_MEM_LIMIT` | `2g` | Default: `2g`. |
| `LOG_LEVEL` | `info` | Default: `info`. |
| `SERVICE_URL_OPENWA` | `http://127.0.0.1:2785` | Public/local URL for the service. |
| `SERVICE_PASSWORD_OPENWA` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `ENGINE_TYPE` | `whatsapp-web.js` | Default: `whatsapp-web.js`. |
| `AUTO_START_SESSIONS` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
