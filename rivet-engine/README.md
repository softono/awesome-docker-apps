# Rivet Engine

Build and scale stateful workloads with long-lived processes

- **Documentation**: https://www.rivet.dev/docs
- **Category**: `development`
- **Tags**: stateful, actors, realtime, backend, serverless, postgresql

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir rivet-engine && cd rivet-engine
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/rivet-engine/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/rivet-engine/.env.example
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
   ./scripts/setup.sh rivet-engine
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 rivet-engine
   ```

2. **Start the service:**
   ```bash
   cd rivet-engine
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `rivet-engine` | `rivetdev/engine:3.1.1` | `127.0.0.1:6420:6420` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_BASE64_TOKEN` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
