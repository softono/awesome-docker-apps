# Homarr

Homarr is a self-hosted homepage for your services.

- **Documentation**: https://homarr.dev
- **Category**: `productivity`
- **Tags**: homarr,self-hosted,homepage

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir homarr && cd homarr
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/homarr/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/homarr/.env.example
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
   ./scripts/setup.sh homarr
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 homarr
   ```

2. **Start the service:**
   ```bash
   cd homarr
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `homarr` | `ghcr.io/homarr-labs/homarr:v2.13.1` | `127.0.0.1:7575:7575` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_HOMARR` | `http://127.0.0.1:7575` | Public/local URL for the service. |
| `SERVICE_HEX_64_HOMARR` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
