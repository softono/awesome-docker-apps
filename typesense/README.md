# Typesense

Cutting-edge, in-memory search engine for mere mortals. Knowledge of rocket science optional.

- **Documentation**: https://typesense.org/docs
- **Category**: `search`
- **Tags**: search, search-engine, search-api, elasticsearch-alternative

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir typesense && cd typesense
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/typesense/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/typesense/.env.example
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
   ./scripts/setup.sh typesense
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 typesense
   ```

2. **Start the service:**
   ```bash
   cd typesense
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `typesense` | `typesense/typesense:30.2` | `127.0.0.1:8108:8108` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TYPESENSE_ENABLE_CORS` | `true` | Default: `true`. |
| `TYPESENSE_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
