# Convertx

A self-hosted online file converter. Supports over a thousand different formats.

- **Documentation**: https://github.com/C4illin/ConvertX
- **Category**: `backend`
- **Tags**: converter,file,documents,files,directories

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir convertx && cd convertx
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/convertx/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/convertx/.env.example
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
   ./scripts/setup.sh convertx
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 convertx
   ```

2. **Start the service:**
   ```bash
   cd convertx
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `convertx` | `ghcr.io/c4illin/convertx:v0.20.0` | `127.0.0.1:3000:3000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `ACCOUNT_REGISTRATION` | `false` | Default: `false`. |
| `HTTP_ALLOWED` | `true` | Default: `true`. |
| `ALLOW_UNAUTHENTICATED` | `false` | Default: `false`. |
| `AUTO_DELETE_EVERY_N_HOURS` | `24` | Default: `24`. |
| `SERVICE_PASSWORD_CONVERTXJWTSECRET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
