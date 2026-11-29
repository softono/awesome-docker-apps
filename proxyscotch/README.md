# Proxyscotch

A simple proxy server created for https://hoppscotch.io - CORS proxy

- **Documentation**: https://github.com/hoppscotch/proxyscotch
- **Category**: `proxy`
- **Tags**: proxy,hoppscotch,cors

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir proxyscotch && cd proxyscotch
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/proxyscotch/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/proxyscotch/.env.example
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
   ./scripts/setup.sh proxyscotch
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 proxyscotch
   ```

2. **Start the service:**
   ```bash
   cd proxyscotch
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `proxyscotch` | `hoppscotch/proxyscotch:v0.1.4` | `127.0.0.1:9159:9159` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_TOKEN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `ALLOWED_ORIGINS` | `*` | Default: `*`. |
| `BANNED_OUTPUTS` | ``(empty)`` | Required configuration value (set before starting). |
| `BANNED_DESTS` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
