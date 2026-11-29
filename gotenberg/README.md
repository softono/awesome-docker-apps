# Gotenberg

Gotenberg is a Docker-powered stateless API for PDF files.

- **Documentation**: https://gotenberg.dev/docs/getting-started/introduction
- **Category**: `devtools`
- **Tags**: api,backend,pdf,tool

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir gotenberg && cd gotenberg
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/gotenberg/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/gotenberg/.env.example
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
   ./scripts/setup.sh gotenberg
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 gotenberg
   ```

2. **Start the service:**
   ```bash
   cd gotenberg
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `gotenberg` | `gotenberg/gotenberg:9.5.1` | `127.0.0.1:3000:3000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_GOTENBERG` | `admin` | Default username. |
| `SERVICE_PASSWORD_GOTENBERG` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
