# Trailbase

A blazingly fast Rust/SQLite/Wasmtime app server with type-safe APIs

- **Documentation**: https://trailbase.io/
- **Category**: `backend`
- **Tags**: trailbase,backend,saas,mobile,api

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir trailbase && cd trailbase
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/trailbase/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/trailbase/.env.example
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
   ./scripts/setup.sh trailbase
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 trailbase
   ```

2. **Start the service:**
   ```bash
   cd trailbase
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `trailbase` | `trailbase/trailbase:0.35.12` | `127.0.0.1:4000:4000` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
