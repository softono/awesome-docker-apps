# Sessy

Email observability platform for monitoring and analyzing email systems.

- **Documentation**: https://github.com/marckohlbrugge/sessy/blob/main/docs/docker-deployment.md
- **Category**: `monitoring`
- **Tags**: email, observability, monitoring, analytics

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir sessy && cd sessy
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/sessy/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/sessy/.env.example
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
   ./scripts/setup.sh sessy
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 sessy
   ```

2. **Start the service:**
   ```bash
   cd sessy
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `sessy` | `ghcr.io/marckohlbrugge/sessy:main` | `127.0.0.1:80:80` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
