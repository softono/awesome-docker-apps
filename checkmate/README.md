# Checkmate

An open source server and websites monitoring application

- **Documentation**: https://docs.checkmate.so/
- **Category**: `monitoring`
- **Tags**: monitoring,server,uptime,healthcheck

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir checkmate && cd checkmate
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/checkmate/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/checkmate/.env.example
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
   ./scripts/setup.sh checkmate
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 checkmate
   ```

2. **Start the service:**
   ```bash
   cd checkmate
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `checkmate` | `ghcr.io/bluewave-labs/checkmate-backend-mono-multiarch:v3.9.2` | `127.0.0.1:52345:52345` |
| `mongodb` | `ghcr.io/bluewave-labs/checkmate-mongo:v3.9.2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_CHECKMATE` | `http://127.0.0.1:52345` | Public/local URL for the service. |
| `SERVICE_PASSWORD_64_JWT` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
