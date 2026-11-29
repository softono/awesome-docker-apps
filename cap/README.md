# Cap

Cap is the open source alternative to Loom. Lightweight, powerful, and cross-platform. Record and share in seconds.

- **Documentation**: https://cap.so
- **Category**: `media`
- **Tags**: cap,loom,open,source,low,code

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir cap && cd cap
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/cap/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/cap/.env.example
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
   ./scripts/setup.sh cap
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 cap
   ```

2. **Start the service:**
   ```bash
   cd cap
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `cap-web` | `ghcr.io/capsoftware/cap-web:latest` | `127.0.0.1:3000:3000` |
| `cap-db` | `mysql:8.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `MYSQL_DATABASE` | `planetscale` | Default: `planetscale`. |
| `SERVICE_URL_CAP` | `http://127.0.0.1:5679` | Public/local URL for the service. |
| `SERVICE_PASSWORD_64_DATABASEENCRYPTIONKEY` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `SERVICE_PASSWORD_64_NEXTAUTHSECRET` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `CAP_AWS_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `CAP_AWS_SECRET_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `CAP_AWS_BUCKET` | ``(empty)`` | Required configuration value (set before starting). |
| `CAP_AWS_REGION` | ``(empty)`` | Required configuration value (set before starting). |
| `S3_PUBLIC_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `S3_INTERNAL_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `S3_PATH_STYLE` | `true` | Default: `true`. |
| `CAP_AWS_ENDPOINT` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_MYSQLROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MYSQL_ALLOW_EMPTY_PASSWORD` | `yes` | Default: `yes`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
