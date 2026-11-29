# Logto

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `postgres` service(s) instead of running bundled database containers. Start the shared database stack(s) first. Ensure the target database and user configured in `.env` already exist in the shared database instance.

A comprehensive identity solution covering both the front and backend, complete with pre-built infrastructure and enterprise-grade solutions.

- **Documentation**: https://docs.logto.io/docs/tutorials/get-started/#logto-oss-self-hosted
- **Category**: `auth`
- **Tags**: logto,identity,login,authentication,oauth,oidc,openid

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir logto-main && cd logto-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/logto-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/logto-main/.env.example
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
   ./scripts/setup.sh logto
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 logto
   ```

2. **Start the service:**
   ```bash
   cd logto
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `logto` | `svhd/logto:${TAG-1.46.0}` | `127.0.0.1:3001:3001` |
| `postgres` | `postgres:17-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TAG` | `1.46.0` | Default: `1.46.0`. |
| `SERVICE_USER_POSTGRES` | `postgres` | Username for postgres. |
| `SERVICE_PASSWORD_POSTGRES` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `POSTGRES_DB` | `logto` | Default: `logto`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
