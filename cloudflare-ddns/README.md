# Cloudflare Ddns

A small, feature-rich, and robust Cloudflare DDNS updater.

- **Documentation**: https://github.com/favonia/cloudflare-ddns
- **Category**: `automation`
- **Tags**: cloud, ddns

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir cloudflare-ddns && cd cloudflare-ddns
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/cloudflare-ddns/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/cloudflare-ddns/.env.example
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
   ./scripts/setup.sh cloudflare-ddns
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 cloudflare-ddns
   ```

2. **Start the service:**
   ```bash
   cd cloudflare-ddns
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `cloudflare-ddns` | `favonia/cloudflare-ddns:1.18.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `CLOUDFLARE_API_TOKEN` | ``(empty)`` | Required configuration value (set before starting). |
| `DOMAINS` | ``(empty)`` | Required configuration value (set before starting). |
| `PROXIED` | `false` | Default: `false`. |
| `IP6_PROVIDER` | `none` | Default: `none`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
