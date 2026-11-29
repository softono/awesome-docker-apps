# Cloudbeaver

CloudBeaver is a lightweight web application designed for comprehensive data management.

- **Documentation**: https://dbeaver.com/docs/cloudbeaver/
- **Category**: `devtools`
- **Tags**: dbeaver, data management, data, database, mysql, postgres, sqlite, sql, mongodb

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir cloudbeaver && cd cloudbeaver
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/cloudbeaver/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/cloudbeaver/.env.example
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
   ./scripts/setup.sh cloudbeaver
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 cloudbeaver
   ```

2. **Start the service:**
   ```bash
   cd cloudbeaver
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `cloudbeaver` | `dbeaver/cloudbeaver:26` | `127.0.0.1:8978:8978` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
