# Notifuse

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Self-hosted email marketing and automation platform with built-in cookieless web analytics.

- **Documentation**: https://docs.notifuse.com/self-hosting/installation
- **Category**: `email`
- **Tags**: email, newsletter, marketing, automation, smtp, analytics, self-hosted

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir notifuse-main && cd notifuse-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/notifuse-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/notifuse-main/.env.example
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
   ./scripts/setup.sh notifuse
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 notifuse
   ```

2. **Start the service:**
   ```bash
   cd notifuse
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `notifuse` | `notifuse/notifuse:v44.0` | `127.0.0.1:8080:8080` |
| `postgres` | `postgres:18-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_NOTIFUSE` | `http://127.0.0.1:8080` | Public/local URL for the service. |
| `SERVICE_REALBASE64_64_NOTIFUSE` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `NOTIFUSE_ROOT_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |
| `NOTIFUSE_SMTP_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `NOTIFUSE_SMTP_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `NOTIFUSE_SMTP_USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `NOTIFUSE_SMTP_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `NOTIFUSE_SMTP_FROM_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |
| `NOTIFUSE_SMTP_FROM_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `NOTIFUSE_SMTP_EHLO_HOSTNAME` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
