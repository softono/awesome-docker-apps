# Wireguard Easy

The easiest way to run WireGuard VPN + Web-based Admin UI.

- **Documentation**: https://wg-easy.github.io/wg-easy/latest/
- **Category**: `vpn`
- **Tags**: wireguard,vpn,web,admin

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir wireguard-easy && cd wireguard-easy
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/wireguard-easy/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/wireguard-easy/.env.example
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
   ./scripts/setup.sh wireguard-easy
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 wireguard-easy
   ```

2. **Start the service:**
   ```bash
   cd wireguard-easy
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `wg-easy` | `ghcr.io/wg-easy/wg-easy:15.5.0` | `51820:51820/udp` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_ADMIN` | `admin` | Default username. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_FQDN_WIREGUARDEASY` | `localhost` | Domain/hostname for the service. |
| `INSECURE` | `false` | Default: `false`. |
| `DISABLE_IPV6` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
