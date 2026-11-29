# Netbird Client

Connect your devices into a secure WireGuard®-based overlay network with SSO, MFA and granular access controls.

- **Documentation**: https://docs.netbird.io/how-to/examples#net-bird-client-in-docker
- **Category**: `vpn`
- **Tags**: wireguard, mesh-networks, vpn, zero-trust-network-access, open source

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir netbird-client && cd netbird-client
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/netbird-client/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/netbird-client/.env.example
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
   ./scripts/setup.sh netbird-client
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 netbird-client
   ```

2. **Start the service:**
   ```bash
   cd netbird-client
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `netbird-client` | `netbirdio/netbird:0.83.1` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `NB_SETUP_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `NB_MANAGEMENT_URL` | `https://api.netbird.io:443` | Default: `https://api.netbird.io:443`. |
| `NB_ENABLE_ROSENPASS` | `false` | Default: `false`. |
| `NB_LAZY_CONN` | `off` | Default: `off`. |
| `NB_LOG_LEVEL` | `info` | Default: `info`. |
| `NB_DISABLE_DNS` | `false` | Default: `false`. |
| `NB_ALLOW_SERVER_SSH` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
