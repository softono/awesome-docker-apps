# Altcha

ALTCHA Sentinel protects websites and APIs from spam, bots, and abuse.

- **Documentation**: https://altcha.org/docs/sentinel/install/docker/
- **Category**: `security`
- **Tags**: captcha, anti-spam, bot protection, privacy, security

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir altcha && cd altcha
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/altcha/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/altcha/.env.example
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
   ./scripts/setup.sh altcha
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 altcha
   ```

2. **Start the service:**
   ```bash
   cd altcha
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `altcha` | `ghcr.io/altcha-org/sentinel:${ALTCHA_VERSION:-1.43.0}` | `127.0.0.1:8080:8080` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `ALTCHA_VERSION` | `1.43.0` | Default: `1.43.0`. |
| `SERVICE_PASSWORD_ALTCHA` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
