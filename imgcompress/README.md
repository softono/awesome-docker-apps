# Imgcompress

Offline image compression, conversion, and AI background removal for Docker homelabs.

- **Documentation**: https://imgcompress.karimzouine.com
- **Category**: `media`
- **Tags**: compress,photo,server,metadata

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir imgcompress && cd imgcompress
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/imgcompress/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/imgcompress/.env.example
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
   ./scripts/setup.sh imgcompress
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 imgcompress
   ```

2. **Start the service:**
   ```bash
   cd imgcompress
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `imgcompress` | `karimz1/imgcompress:1.0.0` | `127.0.0.1:5000:5000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `DISABLE_LOGO` | `false` | Default: `false`. |
| `DISABLE_STORAGE_MANAGEMENT` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
