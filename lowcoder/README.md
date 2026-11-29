# Lowcoder

Lowcoder (forked from OpenBlocks) is a self-hosted, open-source, low-code platform for building internal tools.

- **Documentation**: https://docs.lowcoder.cloud/
- **Category**: `productivity`
- **Tags**: lowcoder,openblocks,low,code,platform,open,source,low,code

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir lowcoder && cd lowcoder
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/lowcoder/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/lowcoder/.env.example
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
   ./scripts/setup.sh lowcoder
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 lowcoder
   ```

2. **Start the service:**
   ```bash
   cd lowcoder
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `lowcoder` | `lowcoderorg/lowcoder-ce:3.0.0` | `127.0.0.1:3000:3000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `LOWCODER_EMAIL_SIGNUP_ENABLED` | `true` | Default: `true`. |
| `SERVICE_PASSWORD_ENCRYPTION` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_SALT` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
