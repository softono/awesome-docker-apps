# Orbit

Self-hosted workspace for teams with tasks, docs, chat, and an MCP server for AI clients.

- **Documentation**: https://github.com/coollabsio/orbit/blob/main/docs/operations.md
- **Category**: `productivity`
- **Tags**: orbit,tasks,docs,wiki,chat,project-management,kanban,mcp,ai,coollabs

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir orbit && cd orbit
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/orbit/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/orbit/.env.example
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
   ./scripts/setup.sh orbit
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 orbit
   ```

2. **Start the service:**
   ```bash
   cd orbit
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `orbit` | `ghcr.io/coollabsio/orbit:0.3.0` | `127.0.0.1:8080:8080` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_ORBIT` | `http://127.0.0.1:8080` | Public/local URL for the service. |
| `ORBIT_TRUSTED_PROXIES` | `127.0.0.1/32,10.0.0.0/8,172.16.0.0/12,192.168.0.0/16` | Default: `127.0.0.1/32,10.0.0.0/8,172.16.0.0/12,192.168.0.0/16`. |
| `SERVICE_REALBASE64_32_APPKEY` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
