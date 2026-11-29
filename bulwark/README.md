# Bulwark

Modern webmail platform

- **Documentation**: https://bulwarkmail.org/docs
- **Category**: `Mail`
- **Tags**: mail,webmail,jmap,email,messaging

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir bulwark && cd bulwark
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/bulwark/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/bulwark/.env.example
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
   ./scripts/setup.sh bulwark
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 bulwark
   ```

2. **Start the service:**
   ```bash
   cd bulwark
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `bulwark` | `ghcr.io/bulwarkmail/webmail:v1.21.2` | `127.0.0.1:3000:3000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `JMAP_SERVER_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVICE_HEX_64_BULWARK` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
