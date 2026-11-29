# Neon Ws Proxy

The database you love, on a serverless platform designed to help you build reliable and scalable applications faster.

- **Documentation**: https://neon.tech
- **Category**: `proxy`
- **Tags**: proxy, neon, postgresql

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir neon-ws-proxy && cd neon-ws-proxy
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/neon-ws-proxy/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/neon-ws-proxy/.env.example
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
   ./scripts/setup.sh neon-ws-proxy
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 neon-ws-proxy
   ```

2. **Start the service:**
   ```bash
   cd neon-ws-proxy
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `neon-proxy` | `ghcr.io/neondatabase/wsproxy:latest` | `127.0.0.1:2112:2112` |
| `postgres` | `postgres:17-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_POSTGRESQL` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRESQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRESQL_DATABASE` | `postgres` | Default: `postgres`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
