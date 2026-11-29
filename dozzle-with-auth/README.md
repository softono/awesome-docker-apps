# Dozzle With Auth

Dozzle is a simple and lightweight web UI for Docker logs.

- **Documentation**: https://dozzle.dev/
- **Category**: `devtools`
- **Tags**: dozzle,docker,logs,web-ui

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir dozzle-with-auth && cd dozzle-with-auth
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/dozzle-with-auth/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/dozzle-with-auth/.env.example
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
   ./scripts/setup.sh dozzle-with-auth
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 dozzle-with-auth
   ```

2. **Start the service:**
   ```bash
   cd dozzle-with-auth
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `dozzle` | `amir20/dozzle:v11.4.3` | `127.0.0.1:8080:8080` |

## Included Files

- `data/users.yml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
