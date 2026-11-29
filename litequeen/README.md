# Litequeen

Lite Queen is an open-source SQLite database management software that runs on your server.

- **Documentation**: https://litequeen.com/
- **Category**: `database`
- **Tags**: sqlite, sqlite-database-management, self-hosted, VPS, database

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir litequeen && cd litequeen
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/litequeen/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/litequeen/.env.example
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
   ./scripts/setup.sh litequeen
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 litequeen
   ```

2. **Start the service:**
   ```bash
   cd litequeen
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `litequeen` | `kivsegrob/lite-queen:latest` | `127.0.0.1:8000:8000` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
