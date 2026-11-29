# Gramps Web

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Open Source Online Genealogy System.

- **Documentation**: https://www.grampsweb.org/install_setup/setup/
- **Category**: `family`
- **Tags**: family, genealogy, personal

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir gramps-web-main && cd gramps-web-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/gramps-web-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/gramps-web-main/.env.example
   ```

2. **Configure `.env`:**

   **Option A: Automated (Recommended)** — Download and run the setup script to create `.env` and automatically generate secure random values for any `generate_random_key:<type>|<length>` placeholders (`alnum`, `hex`, or `base64`):

   **Linux / macOS / Git Bash:**
   ```bash
   curl -fsSL -o setup.sh https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.sh
   chmod +x setup.sh
   ./setup.sh
   ```

   **Windows (PowerShell):**
   ```powershell
   curl.exe -fsSL -o setup.ps1 https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.ps1
   .\setup.ps1
   ```

   **Option B: Manual** — Copy `.env.example` to `.env` and replace any `generate_random_key:<type>|<length>` placeholders manually (for example using `openssl rand -hex 16`):
   ```bash
   cp .env.example .env
   ```

   Open `.env` and customize any domains, ports, or credentials as needed.

3. **Start the service:**
   ```bash
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `grampsweb` | `ghcr.io/gramps-project/grampsweb:26.11.2` | `127.0.0.1:5000:5000` |
| `grampsweb_celery` | `ghcr.io/gramps-project/grampsweb:26.11.2` | `-` |
| `grampsweb_redis` | `docker.io/library/redis:7.2.4-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_GRAMPSWEB` | `http://127.0.0.1:5000` | Public/local URL for the service. |
| `GRAMPSWEB_TREE` | `Gramps Web` | Default: `Gramps Web`. |
| `GUNICORN_NUM_WORKERS` | `2` | Default: `2`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
