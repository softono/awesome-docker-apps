# Onetimesecret

> **Shared Database (`-main`) Variant:** This stack connects to the shared external `redis` service(s) instead of running bundled database containers. Start the shared database stack(s) first.

Share sensitive information securely with self-destructing links that are only viewable once.

- **Documentation**: https://docs.onetimesecret.com
- **Category**: `security`
- **Tags**: auth,password,secret,secure

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir onetimesecret-main && cd onetimesecret-main
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/onetimesecret-main/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/onetimesecret-main/.env.example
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
   ./scripts/setup.sh onetimesecret
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 onetimesecret
   ```

2. **Start the service:**
   ```bash
   cd onetimesecret
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `onetimesecret` | `onetimesecret/onetimesecret:v0.26.19` | `127.0.0.1:3000:3000` |
| `redis` | `redis:8-alpine` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `AUTH_AUTOVERIFY` | `true` | Default: `true`. |
| `AUTH_SIGNUP` | `true` | Default: `true`. |
| `COLONEL` | `admin@example.com` | Default: `admin@example.com`. |
| `HOST` | `localhost` | Default: `localhost`. |
| `SERVICE_PASSWORD_REDIS` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_PASSWORD_ONETIMESECRET` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SSL` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
