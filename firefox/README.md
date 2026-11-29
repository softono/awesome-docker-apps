# Firefox

Fast, private, and self-hosted secure browser for browsing without limits.

- **Documentation**: https://github.com/jlesage/docker-firefox
- **Category**: `productivity`
- **Tags**: browser, web, privacy

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir firefox && cd firefox
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/firefox/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/firefox/.env.example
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
   ./scripts/setup.sh firefox
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 firefox
   ```

2. **Start the service:**
   ```bash
   cd firefox
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `firefox` | `jlesage/firefox:v26.09.1` | `127.0.0.1:5800:5800` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
