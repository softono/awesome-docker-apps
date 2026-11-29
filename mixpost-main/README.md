# Mixpost

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Mixpost is a robust and versatile social media management software, designed to streamline social media operations and enhance content marketing strategies.

- **Documentation**: https://docs.mixpost.app/lite
- **Category**: `analytics`
- **Tags**: social media, marketing, content, management, automation, self-hosted

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir mixpost-main && cd mixpost-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/mixpost-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/mixpost-main/.env.example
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
   ./scripts/setup.sh mixpost
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 mixpost
   ```

2. **Start the service:**
   ```bash
   cd mixpost
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `mixpost` | `inovector/mixpost:v2.6.0` | `127.0.0.1:80:80` |
| `mysql` | `mysql/mysql-server:8.0` | `-` |
| `redis` | `redis:8.10.3-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_BASE64_MIXPOST` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_URL_MIXPOST` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `MYSQL_DATABASE` | `mixpost_db` | Default: `mixpost_db`. |
| `SERVICE_USER_MYSQL` | `mysql` | Username for mysql. |
| `SERVICE_PASSWORD_MYSQL` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SSL_EMAIL` | `user@example.com` | Default: `user@example.com`. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_MYSQLROOT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Included Files

- `etc/coolify-start.sh`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
