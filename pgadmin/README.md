# Pgadmin

pgAdmin is a web-based database management tool for administering your PostgreSQL databases through a user-friendly interface.

- **Documentation**: https://www.pgadmin.org/docs/pgadmin4/latest/container_deployment.html
- **Category**: `database`
- **Tags**: database management

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir pgadmin && cd pgadmin
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/pgadmin/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/pgadmin/.env.example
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
   ./scripts/setup.sh pgadmin
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 pgadmin
   ```

2. **Start the service:**
   ```bash
   cd pgadmin
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `pgadmin` | `dpage/pgadmin4:9.19.0` | `127.0.0.1:80:80` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `PGADMIN_DEFAULT_EMAIL` | ``(empty)`` | Required configuration value (set before starting). |
| `PGADMIN_DEFAULT_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
