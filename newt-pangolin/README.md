# Newt Pangolin

Pangolin tunnels your services to the internet so you can access anything from anywhere.

- **Documentation**: https://docs.digpangolin.com/manage/sites/install-site
- **Category**: `proxy`
- **Tags**: wireguard, reverse-proxy, zero-trust-network-access, open source

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir newt-pangolin && cd newt-pangolin
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/newt-pangolin/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/newt-pangolin/.env.example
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
   ./scripts/setup.sh newt-pangolin
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 newt-pangolin
   ```

2. **Start the service:**
   ```bash
   cd newt-pangolin
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `newt` | `fosrl/newt:1.20.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `PANGOLIN_ENDPOINT` | `https://pangolin.domain.tld` | Default: `https://pangolin.domain.tld`. |
| `NEWT_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `NEWT_SECRET` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
