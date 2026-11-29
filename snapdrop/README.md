# Snapdrop

A self-hosted file-sharing service for secure and convenient file transfers, whether on a local network or the internet.

- **Documentation**: https://github.com/RobinLinus/snapdrop
- **Category**: `productivity`
- **Tags**: file, sharing, transfer, local, network, internet

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir snapdrop && cd snapdrop
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/snapdrop/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/snapdrop/.env.example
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
   ./scripts/setup.sh snapdrop
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 snapdrop
   ```

2. **Start the service:**
   ```bash
   cd snapdrop
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `snapdrop` | `linuxserver/snapdrop:version-b8b78cc2` | `127.0.0.1:80:80` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
