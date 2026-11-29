# Paperless

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Paperless-ngx is a community-supported open-source document management system that transforms your physical documents into a searchable online archive so you can keep, well, less paper.

- **Documentation**: https://docs.paperless-ngx.com/configuration/
- **Category**: `productivity`

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir paperless-main && cd paperless-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/paperless-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/paperless-main/.env.example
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
   ./scripts/setup.sh paperless
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 paperless
   ```

2. **Start the service:**
   ```bash
   cd paperless
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `redis` | `valkey/valkey:9-alpine` | `127.0.0.1:8000:8000` |
| `paperless` | `paperlessngx/paperless-ngx:3.4.2` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_PASSWORD_PAPERLESS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_PAPERLESS` | `admin` | Default username. |
| `SERVICE_REALBASE64_64_PAPERLESS` | `generate_random_key:base64\|64` | Auto-generated 64-byte base64 secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
