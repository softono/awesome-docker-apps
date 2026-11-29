# Newapi

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

The next-generation LLM gateway and AI asset management system supports multiple languages.

- **Documentation**: https://docs.newapi.pro/en/getting-started/
- **Category**: `api`
- **Tags**: api, openai, llm, api-gateway, api-management

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir newapi-main && cd newapi-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/newapi-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/newapi-main/.env.example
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
   ./scripts/setup.sh newapi
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 newapi
   ```

2. **Start the service:**
   ```bash
   cd newapi
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `new-api` | `calciumion/new-api:v0.9.3.0` | `127.0.0.1:3000:3000` |
| `postgresql` | `postgres:16-alpine` | `-` |
| `redis` | `redis:8-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `POSTGRES_DATABASE` | `newapi` | Default: `newapi`. |
| `TZ` | `Asia/Shanghai` | Default: `Asia/Shanghai`. |
| `ERROR_LOG_ENABLED` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
