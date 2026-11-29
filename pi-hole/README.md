# Pi Hole

Network-wide Ad Blocking

- **Documentation**: https://pi-hole.net/
- **Category**: `proxy`
- **Tags**: ad-block,dns,sinkhole,ntp,dhcp

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir pi-hole && cd pi-hole
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/pi-hole/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/pi-hole/.env.example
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
   ./scripts/setup.sh pi-hole
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 pi-hole
   ```

2. **Start the service:**
   ```bash
   cd pi-hole
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `pihole` | `pihole/pihole:2026.11.0` | `${PIHOLE_DNS_BIND_ADDRESS:-127.0.0.1}:53:53/tcp, ${PIHOLE_DNS_BIND_ADDRESS:-127.0.0.1}:53:53/udp` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `PIHOLE_DNS_BIND_ADDRESS` | `127.0.0.1` | Default: `127.0.0.1`. |
| `TZ` | `Europe/London` | Default: `Europe/London`. |
| `SERVICE_PASSWORD_PIHOLE` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `FTLCONF_dns_listeningMode` | `all` | Default: `all`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
