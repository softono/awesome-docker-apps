# Cap Captcha

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

The self-hosted CAPTCHA for the modern web.

- **Documentation**: https://capjs.js.org/guide/
- **Category**: `security`
- **Tags**: captcha,security,privacy,proof-of-work

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir cap-captcha-main && cd cap-captcha-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/cap-captcha-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/cap-captcha-main/.env.example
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
   ./scripts/setup.sh cap-captcha
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 cap-captcha
   ```

2. **Start the service:**
   ```bash
   cd cap-captcha
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `cap` | `tiago2/cap:4.0.15` | `127.0.0.1:3000:3000` |
| `valkey` | `valkey/valkey:9-alpine` | `-` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
