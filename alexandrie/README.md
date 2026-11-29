# Alexandrie

A powerful Markdown workspace designed for speed, clarity, and creativity.

- **Documentation**: https://github.com/Smaug6739/Alexandrie/tree/main/docs
- **Category**: `productivity`
- **Tags**: note-taking, markdown, knowledge-management, personal-wiki, productivity

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir alexandrie && cd alexandrie
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/alexandrie/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/alexandrie/.env.example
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
| `frontend` | `ghcr.io/smaug6739/alexandrie-frontend:v8.14.4` | `127.0.0.1:8200:8200` |
| `backend` | `ghcr.io/smaug6739/alexandrie-backend:v8.14.4` | `-` |
| `mysql` | `mysql:8.0` | `-` |
| `rustfs` | `rustfs/rustfs:1.0.0-beta.8` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `CONFIG_DISABLE_SIGNUP` | `false` | Default: `false`. |
| `CONFIG_DISABLE_LANDING` | `false` | Default: `false`. |
| `SERVICE_URL_BACKEND` | `http://127.0.0.1:8200` | Public/local URL for the service. |
| `SERVICE_URL_RUSTFS` | `http://127.0.0.1:8200` | Public/local URL for the service. |
| `CDN_ENDPOINT` | `/alexandrie/` | Default: `/alexandrie/`. |
| `SERVICE_URL_FRONTEND` | `http://127.0.0.1:8200` | Public/local URL for the service. |
| `SERVICE_PASSWORD_JWT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `ALLOW_UNSECURE` | `false` | Default: `false`. |
| `MYSQL_DATABASE` | `alexandrie-db` | Default: `alexandrie-db`. |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MINIO_SECURE` | `false` | Default: `false`. |
| `SERVICE_USER_RUSTFS` | `admin` | Default username. |
| `SERVICE_PASSWORD_RUSTFS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MINIO_BUCKET` | `alexandrie` | Default: `alexandrie`. |
| `SMTP_HOST` | ``(empty)`` | Optional configuration value. |
| `SMTP_MAIL` | ``(empty)`` | Optional configuration value. |
| `SMTP_PASSWORD` | ``(empty)`` | Optional configuration value. |
| `SERVICE_PASSWORD_MYSQLROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `RUSTFS_CONSOLE_ENABLE` | `false` | Default: `false`. |
| `RUSTFS_LOG_LEVEL` | `info` | Default: `info`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
