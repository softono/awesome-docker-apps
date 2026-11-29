# Audiobookshelf

Self-hosted audiobook, ebook, and podcast server

- **Documentation**: https://www.audiobookshelf.org/
- **Category**: `media`
- **Tags**: audiobooks, ebooks, podcasts, server, self-hosted

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir audiobookshelf && cd audiobookshelf
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/audiobookshelf/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/audiobookshelf/.env.example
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
   ./scripts/setup.sh audiobookshelf
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 audiobookshelf
   ```

2. **Start the service:**
   ```bash
   cd audiobookshelf
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `audiobookshelf` | `ghcr.io/advplyr/audiobookshelf:2.37.2` | `127.0.0.1:80:80` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TIMEZONE` | `America/Toronto` | Default: `America/Toronto`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
