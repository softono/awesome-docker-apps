# Wings

The server control plane for Pterodactyl Panel. Written from the ground-up with security, speed, and stability in mind.

- **Documentation**: https://pterodactyl.io/
- **Category**: `devtools`
- **Tags**: game, game server, management, panel, minecraft

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir wings && cd wings
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/wings/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/wings/.env.example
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
   ./scripts/setup.sh wings
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 wings
   ```

2. **Start the service:**
   ```bash
   cd wings
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `wings` | `ghcr.io/pterodactyl/wings:v1.13.5` | `2022:2022` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TIMEZONE` | `UTC` | Default: `UTC`. |

## Included Files

- `etc/config.yml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
