# Web Check

All-in-one OSINT tool for analysing any website

- **Documentation**: https://github.com/lissy93/web-check
- **Category**: `monitoring`
- **Tags**: osint, website, analysis

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir web-check && cd web-check
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/web-check/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/web-check/.env.example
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
   ./scripts/setup.sh web-check
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 web-check
   ```

2. **Start the service:**
   ```bash
   cd web-check
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `web-check` | `lissy93/web-check:2.4.2` | `127.0.0.1:3000:3000` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
