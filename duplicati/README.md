# Duplicati

Duplicati is a backup solution, allowing you to make scheduled backups with encryption.

- **Documentation**: https://duplicati.readthedocs.io
- **Category**: `storage`
- **Tags**: backup, encryption

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir duplicati && cd duplicati
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/duplicati/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/duplicati/.env.example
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
   ./scripts/setup.sh duplicati
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 duplicati
   ```

2. **Start the service:**
   ```bash
   cd duplicati
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `duplicati` | `lscr.io/linuxserver/duplicati:v2.4.1.0_stable_2026-10-29-ls318` | `127.0.0.1:8200:8200` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `Europe/London` | Default: `Europe/London`. |
| `SERVICE_PASSWORD_ENCRYPT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_WEB` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
