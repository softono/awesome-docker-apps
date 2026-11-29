# Linkding Plus

A self-hosted bookmark manager designed to be minimal, fast, and easy to set up. (Includes feature for archiving websites as HTML snapshots)

- **Documentation**: https://linkding.link/
- **Category**: `RSS`
- **Tags**: rss, feed

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir linkding-plus && cd linkding-plus
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/linkding-plus/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/linkding-plus/.env.example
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
   ./scripts/setup.sh linkding-plus
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 linkding-plus
   ```

2. **Start the service:**
   ```bash
   cd linkding-plus
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `linkding-plus` | `sissbruecker/linkding:1.47.0-plus` | `127.0.0.1:9090:9090` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_LINKDING` | `admin` | Default username. |
| `SERVICE_PASSWORD_LINKDING` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
