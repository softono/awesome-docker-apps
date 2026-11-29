# Dashy

A self-hostable personal dashboard built for you. Includes status-checking, widgets, themes, icon packs, a UI editor and tons more!

- **Documentation**: https://dashy.to/docs
- **Category**: `productivity`
- **Tags**: dashboard, personal, self-hostable

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir dashy && cd dashy
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/dashy/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/dashy/.env.example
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
   ./scripts/setup.sh dashy
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 dashy
   ```

2. **Start the service:**
   ```bash
   cd dashy
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `dashy` | `lissy93/dashy:4.9.18` | `127.0.0.1:8080:8080` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TIMEZONE` | `UTC` | Default: `UTC`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
