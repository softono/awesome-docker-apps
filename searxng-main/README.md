# Searxng

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

SearXNG is a free internet metasearch engine which aggregates results from more than 70 search services.

- **Documentation**: https://docs.searxng.org
- **Category**: `search`
- **Tags**: search, google, engine, images, documents, rss, proxy, news, web, api

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir searxng-main && cd searxng-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/searxng-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/searxng-main/.env.example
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
   ./scripts/setup.sh searxng
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 searxng
   ```

2. **Start the service:**
   ```bash
   cd searxng
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `searxng` | `searxng/searxng:2026.11.15-2d500cb6b` | `127.0.0.1:8080:8080` |
| `valkey` | `valkey/valkey:9-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `INSTANCE_NAME` | `coolify` | Default: `coolify`. |
| `SERVICE_URL_SEARXNG_8080` | `http://127.0.0.1:8080` | Public/local URL for the service. |
| `SEARXNG_BIND_ADDRESS` | `0.0.0.0` | Default: `0.0.0.0`. |
| `SERVICE_PASSWORD_SEARXNGSECRET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Included Files

- `settings.yml`
- `limiter.toml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
