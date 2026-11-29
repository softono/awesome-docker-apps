# Tailscale Client

Tailscale securely connects your devices over the internet using WireGuard.

- **Documentation**: https://tailscale.com/kb
- **Category**: `networking`
- **Tags**: vpn, wireguard, remote-access

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir tailscale-client && cd tailscale-client
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/tailscale-client/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/tailscale-client/.env.example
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
   ./scripts/setup.sh tailscale-client
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 tailscale-client
   ```

2. **Start the service:**
   ```bash
   cd tailscale-client
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `tailscale-client` | `tailscale/tailscale:v1.104.7` | `-` |
| `nginx` | `nginx:1.31.8` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TS_HOSTNAME` | `coolify-ts` | Default: `coolify-ts`. |
| `TS_AUTHKEY` | ``(empty)`` | Required configuration value (set before starting). |
| `TS_STATE_DIR` | `/var/lib/tailscale` | Default: `/var/lib/tailscale`. |
| `TS_USERSPACE` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
