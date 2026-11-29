# Karakeep

A self-hostable bookmark-everything app (links, notes and images) with AI-based automatic tagging and full text search

- **Documentation**: https://docs.karakeep.app/
- **Category**: `productivity`
- **Tags**: media,read-it-later,pocket-alternative,omnivore-alternative,instapaper-alternative

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir karakeep && cd karakeep
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/karakeep/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/karakeep/.env.example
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
   ./scripts/setup.sh karakeep
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 karakeep
   ```

2. **Start the service:**
   ```bash
   cd karakeep
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `web` | `ghcr.io/karakeep-app/karakeep:0.35.0` | `127.0.0.1:3000:3000` |
| `chrome` | `ghcr.io/karakeep-app/karakeep-chrome:157.0.8103.78-r1` | `-` |
| `meilisearch` | `getmeili/meilisearch:v1.55.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_KARAKEEP` | `http://127.0.0.1:3000` | Public/local URL for the service. |
| `SERVICE_PASSWORD_KARAKEEPNEXTAUTH` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_MEILI` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_OPENAI_API_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_DISABLE_SIGNUPS` | `false` | Default: `false`. |
| `MEILI_NO_ANALYTICS` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
