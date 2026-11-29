# Deno Kv

The Denoland key-value database

- **Documentation**: https://docs.deno.com/deploy/kv/manual/
- **Category**: `database`
- **Tags**: deno, kv, key-value, database

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir deno-kv && cd deno-kv
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/deno-kv/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/deno-kv/.env.example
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
   ./scripts/setup.sh deno-kv
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 deno-kv
   ```

2. **Start the service:**
   ```bash
   cd deno-kv
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `denokv` | `ghcr.io/denoland/denokv:0.14.0` | `127.0.0.1:4512:4512` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_DENOKV` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `COOLIFY_VOLUME_APP` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
