# Appsmith

A low-code application platform for building internal tools.

- **Documentation**: https://appsmith.com
- **Category**: `productivity`
- **Tags**: lowcode, nocode, no, low, platform

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir appsmith && cd appsmith
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/appsmith/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/appsmith/.env.example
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
   ./scripts/setup.sh appsmith
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 appsmith
   ```

2. **Start the service:**
   ```bash
   cd appsmith
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `appsmith` | `index.docker.io/appsmith/appsmith-ce:v2.7.0` | `127.0.0.1:80:80` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `APPSMITH_MAIL_ENABLED` | `false` | Default: `false`. |
| `APPSMITH_DISABLE_TELEMETRY` | `false` | Default: `false`. |
| `APPSMITH_DISABLE_INTERCOM` | `true` | Default: `true`. |
| `APPSMITH_SENTRY_DSN` | ``(empty)`` | Required configuration value (set before starting). |
| `APPSMITH_SMART_LOOK_ID` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
