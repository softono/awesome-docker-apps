# Libretranslate

Free and open-source machine translation API, entirely self-hosted.

- **Documentation**: https://libretranslate.com/docs/
- **Category**: `ai`
- **Tags**: translate, api

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir libretranslate && cd libretranslate
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/libretranslate/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/libretranslate/.env.example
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
   ./scripts/setup.sh libretranslate
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 libretranslate
   ```

2. **Start the service:**
   ```bash
   cd libretranslate
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `libretranslate` | `libretranslate/libretranslate:v1.9.6` | `127.0.0.1:5000:5000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `LT_SSL` | `true` | Default: `true`. |
| `LT_UPDATE_MODELS` | `true` | Default: `true`. |
| `LT_LOAD_ONLY` | `en,es,fr,de,ja` | Default: `en,es,fr,de,ja`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
