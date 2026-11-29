# Metube

A web GUI for youtube-dl with playlist support. It enables you to effortlessly download videos from YouTube and dozens of other sites.

- **Documentation**: https://github.com/alexta69/metube
- **Category**: `media`
- **Tags**: youtube, download, videos, playlist

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir metube && cd metube
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/metube/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/metube/.env.example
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
   ./scripts/setup.sh metube
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 metube
   ```

2. **Start the service:**
   ```bash
   cd metube
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `metube` | `ghcr.io/alexta69/metube:2026.11.14` | `127.0.0.1:8081:8081` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
