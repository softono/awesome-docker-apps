# Netbird Proxy

NetBird reverse proxy. Expose services of your NetBird network to the internet, with automatic TLS certificates.

- **Documentation**: https://docs.netbird.io/selfhosted/migration/enable-reverse-proxy
- **Category**: `vpn`
- **Tags**: wireguard, reverse-proxy, vpn, zero-trust-network-access, open source

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir netbird-proxy && cd netbird-proxy
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/netbird-proxy/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/netbird-proxy/.env.example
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
| `netbird-proxy` | `netbirdio/reverse-proxy:0.83.1` | `80:80, 443:443` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `NB_PROXY_TOKEN` | ``(empty)`` | Required configuration value (set before starting). |
| `NB_PROXY_MANAGEMENT_ADDRESS` | `https://api.netbird.io:443` | Default: `https://api.netbird.io:443`. |
| `NB_PROXY_DOMAIN` | ``(empty)`` | Required configuration value (set before starting). |
| `NB_PROXY_PRIVATE` | `true` | Default: `true`. |
| `NB_PROXY_ACME_CERTIFICATES` | `true` | Default: `true`. |
| `NB_PROXY_ALLOW_INSECURE` | `false` | Default: `false`. |
| `NB_PROXY_LOG_LEVEL` | `info` | Default: `info`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
