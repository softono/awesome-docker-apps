# Dbx

Lightweight database client supporting more than 90 databases.

- **Documentation**: https://dbxio.com/en/docs/getting-started
- **Category**: `database`
- **Tags**: database,sql,client,management,development

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir dbx && cd dbx
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/dbx/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/dbx/.env.example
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
   ./scripts/setup.sh dbx
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 dbx
   ```

2. **Start the service:**
   ```bash
   cd dbx
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `dbx` | `t8y2/dbx:${DBX_VERSION:-0.6.75}` | `127.0.0.1:4224:4224` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `DBX_VERSION` | `0.6.75` | Default: `0.6.75`. |
| `SERVICE_PASSWORD_DBX` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
