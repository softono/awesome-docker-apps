# Home Assistant

Open source home automation that puts local control and privacy first.

- **Documentation**: https://www.home-assistant.io/installation/linux#docker-compose
- **Category**: `automation`
- **Tags**: home-automation,iot,smart-home,automation,domotics,mqtt,zigbee,zwave

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir home-assistant && cd home-assistant
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/home-assistant/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/home-assistant/.env.example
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
   ./scripts/setup.sh home-assistant
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 home-assistant
   ```

2. **Start the service:**
   ```bash
   cd home-assistant
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `homeassistant` | `ghcr.io/home-assistant/home-assistant:2026.11.1` | `127.0.0.1:8123:8123` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | `UTC` | Default: `UTC`. |

## Included Files

- `configuration.yaml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
