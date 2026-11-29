# Netbird

Self-hosted NetBird control plane: management, signal, relay, STUN and the web dashboard for your WireGuard®-based overlay network.

- **Documentation**: https://docs.netbird.io/selfhosted/selfhosted-quickstart
- **Category**: `vpn`
- **Tags**: wireguard, mesh-networks, vpn, zero-trust-network-access, sso, open source

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir netbird && cd netbird
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/netbird/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/netbird/.env.example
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
   ./scripts/setup.sh netbird
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 netbird
   ```

2. **Start the service:**
   ```bash
   cd netbird
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `netbird-dashboard` | `netbirdio/dashboard:v2.97.0` | `-` |
| `netbird-init` | `alpine:3.24.4` | `-` |
| `netbird-server` | `netbirdio/netbird-server:0.83.1` | `3478:3478/udp` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_NETBIRD_DASHBOARD` | `http://127.0.0.1:80` | Public/local URL for the service. |
| `AUTH_CLIENT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |
| `USE_AUTH0` | `false` | Default: `false`. |
| `AUTH_SUPPORTED_SCOPES` | `openid profile email groups` | Default: `openid profile email groups`. |
| `LETSENCRYPT_DOMAIN` | `none` | Default: `none`. |
| `SERVICE_REALBASE64_32_NBAUTH` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_REALBASE64_32_NBCOOKIE` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_REALBASE64_32_NBSTORE` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `NETBIRD_LOG_LEVEL` | `info` | Default: `info`. |

## Included Files

- `default.conf`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
