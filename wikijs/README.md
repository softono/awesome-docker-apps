# Wikijs

The most powerful and extensible open source Wiki software.

- **Documentation**: https://docs.js.wiki
- **Category**: `cms`
- **Tags**: wiki, collaboration, documentation

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir wikijs && cd wikijs
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/wikijs/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/wikijs/.env.example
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
| `wikijs` | `ghcr.io/requarks/wiki:3` | `127.0.0.1:3000:3000` |
| `postgres` | `postgres:18-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `ADMIN_EMAIL` | `admin@example.com` | Default: `admin@example.com`. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRESQL_DATABASE` | `wiki-db` | Default: `wiki-db`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
