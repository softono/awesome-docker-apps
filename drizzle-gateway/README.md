# Drizzle Gateway

Free self-hosted Drizzle Studio on steroids

- **Documentation**: https://gateway.drizzle.team/
- **Category**: `devtools`
- **Tags**: drizzle,gateway,self-hosted,open-source,low-code

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir drizzle-gateway && cd drizzle-gateway
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/drizzle-gateway/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/drizzle-gateway/.env.example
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
   ./scripts/setup.sh drizzle-gateway
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 drizzle-gateway
   ```

2. **Start the service:**
   ```bash
   cd drizzle-gateway
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `drizzle-gateway` | `ghcr.io/drizzle-team/gateway:1.7.0` | `127.0.0.1:4983:4983` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
