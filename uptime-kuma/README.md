# Uptime Kuma

Uptime Kuma is a monitoring tool for tracking the status and performance of your applications in real-time.

- **Documentation**: https://github.com/louislam/uptime-kuma?tab=readme-ov-file
- **Category**: `monitoring`
- **Tags**: monitoring, status, performance, web, services, applications, real-time

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir uptime-kuma && cd uptime-kuma
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/uptime-kuma/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/uptime-kuma/.env.example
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
   ./scripts/setup.sh uptime-kuma
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 uptime-kuma
   ```

2. **Start the service:**
   ```bash
   cd uptime-kuma
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `uptime-kuma` | `louislam/uptime-kuma:2` | `127.0.0.1:3001:3001` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
