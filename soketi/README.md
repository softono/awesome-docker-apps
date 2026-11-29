# Soketi

Soketi is your simple, fast, and resilient open-source WebSockets server.

- **Documentation**: https://docs.soketi.app
- **Category**: `messaging`
- **Tags**: websockets,open,source,messaging

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir soketi && cd soketi
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/soketi/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/soketi/.env.example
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
   ./scripts/setup.sh soketi
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 soketi
   ```

2. **Start the service:**
   ```bash
   cd soketi
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `soketi` | `quay.io/soketi/soketi:1.6-16-debian` | `127.0.0.1:6001:6001` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `DEBUG` | `0` | Default: `0`. |
| `SERVICE_USER_SOKETI` | `admin` | Default username. |
| `SERVICE_REALBASE64_64_SOKETIKEY` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `SERVICE_REALBASE64_64_SOKETISECRET` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |
| `SOKETI_PUSHER_SCHEME` | `https` | Default: `https`. |
| `DEFAULT_APP_ENABLE_CLIENT_MESSAGES` | ``(empty)`` | Required configuration value (set before starting). |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
