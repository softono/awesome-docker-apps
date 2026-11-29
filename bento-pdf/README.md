# Bento Pdf

Process PDFs entirely in your browser. No uploads. No servers. Complete privacy.

- **Documentation**: https://bentopdf.com/docs
- **Category**: `productivity`
- **Tags**: pdf, manipulation, web, tool

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir bento-pdf && cd bento-pdf
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/bento-pdf/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/bento-pdf/.env.example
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
   ./scripts/setup.sh bento-pdf
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 bento-pdf
   ```

2. **Start the service:**
   ```bash
   cd bento-pdf
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `bento-pdf` | `ghcr.io/alam00000/bentopdf:v2.8.11` | `127.0.0.1:8080:8080` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
