# Meilisearch

MeiliSearch is a powerful, fast, easy to use and deploy search engine.

- **Documentation**: https://www.meilisearch.com
- **Category**: `search`
- **Tags**: search,engine,fulltext,full,text,meilisearch

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir meilisearch && cd meilisearch
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/meilisearch/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/meilisearch/.env.example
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
   ./scripts/setup.sh meilisearch
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 meilisearch
   ```

2. **Start the service:**
   ```bash
   cd meilisearch
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `meilisearch` | `getmeili/meilisearch:v1.57.0` | `127.0.0.1:7700:7700` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `MEILI_NO_ANALYTICS` | `true` | Default: `true`. |
| `MEILI_ENV` | `production` | Default: `production`. |
| `SERVICE_PASSWORD_MEILISEARCH` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
