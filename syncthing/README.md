# Syncthing

Syncthing synchronizes files between two or more computers in real time.

- **Documentation**: https://syncthing.net/
- **Category**: `storage`
- **Tags**: filestorage, data, synchronization

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir syncthing && cd syncthing
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/syncthing/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/syncthing/.env.example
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
   ./scripts/setup.sh syncthing
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 syncthing
   ```

2. **Start the service:**
   ```bash
   cd syncthing
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `syncthing` | `lscr.io/linuxserver/syncthing:2.1.7` | `22000:22000/tcp, 22000:22000/udp, 21027:21027/udp` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `Etc/UTC` | Default: `Etc/UTC`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
