# Databasus

Databasus is a free, open source and self-hosted tool to backup PostgreSQL, MySQL, and MongoDB.

- **Documentation**: https://databasus.com/installation
- **Category**: `devtools`
- **Tags**: postgres,mysql,mongo,backup

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir databasus && cd databasus
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/databasus/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/databasus/.env.example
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
   ./scripts/setup.sh databasus
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 databasus
   ```

2. **Start the service:**
   ```bash
   cd databasus
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `databasus` | `databasus/databasus:v3.70.1` | `127.0.0.1:4005:4005` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
