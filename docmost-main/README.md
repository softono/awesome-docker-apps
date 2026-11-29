# Docmost

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres`, `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

Open-source collaborative wiki and documentation software

- **Documentation**: https://docmost.com/docs/
- **Category**: `productivity`
- **Tags**: documentation, opensource, wiki, confluence, knowledge-base, notion, realtime-collaboration, notion-alternative

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir docmost-main && cd docmost-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/docmost-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/docmost-main/.env.example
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
   ./scripts/setup.sh docmost
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 docmost
   ```

2. **Start the service:**
   ```bash
   cd docmost
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `docmost` | `docmost/docmost:0.97.0` | `127.0.0.1:3000:3000` |
| `postgresql` | `postgres:18-alpine` | `-` |
| `redis` | `redis:8.10-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `MAIL_DRIVER` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_HOST` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_USERNAME` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `SMTP_SECURE` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_FROM_ADDRESS` | ``(empty)`` | Required configuration value (set before starting). |
| `MAIL_FROM_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `POSTMARK_TOKEN` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
