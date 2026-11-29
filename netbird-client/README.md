# Netbird Client

Connect your devices into a secure WireGuard®-based overlay network with SSO, MFA and granular access controls.

- **Documentation**: https://docs.netbird.io/how-to/examples#net-bird-client-in-docker
- **Category**: `vpn`
- **Tags**: wireguard, mesh-networks, vpn, zero-trust-network-access, open source

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir netbird-client && cd netbird-client
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/netbird-client/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/netbird-client/.env.example
   ```

2. **Configure `.env`:**

   **Option A: Automated (Recommended)** — Download and run the setup script to create `.env` and automatically generate secure random values for any `generate_random_key:<type>|<length>` placeholders (`alnum`, `hex`, or `base64`):

   **Linux / macOS / Git Bash:**
   ```bash
   curl -fsSL -o setup.sh https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.sh
   chmod +x setup.sh
   ./setup.sh
   ```

   **Windows (PowerShell):**
   ```powershell
   curl.exe -fsSL -o setup.ps1 https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.ps1
   .\setup.ps1
   ```

   **Option B: Manual** — Copy `.env.example` to `.env` and replace any `generate_random_key:<type>|<length>` placeholders manually (for example using `openssl rand -hex 16`):
   ```bash
   cp .env.example .env
   ```

   Open `.env` and customize any domains, ports, or credentials as needed.

3. **Start the service:**
   ```bash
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
