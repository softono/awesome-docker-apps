# Jean

Open-source desktop and server client for orchestrating AI coding agents.

- **Documentation**: https://github.com/coollabsio/jean/blob/main/docs/headless-server.md
- **Category**: `development`
- **Tags**: jean,ai,coding,agents,development,git,worktrees

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir jean && cd jean
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/jean/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/jean/.env.example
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
   ./scripts/setup.sh jean
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 jean
   ```

2. **Start the service:**
   ```bash
   cd jean
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `jean` | `ghcr.io/coollabsio/jean-server:${JEAN_VERSION:-v1.0.16}` | `127.0.0.1:3456:3456` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `JEAN_VERSION` | `v1.0.16` | Default: `v1.0.16`. |
| `JEAN_HEADLESS` | `1` | Default: `1`. |
| `JEAN_HOST` | `0.0.0.0` | Default: `0.0.0.0`. |
| `JEAN_PORT` | `3456` | Default: `3456`. |
| `SERVICE_PASSWORD_64_JEAN` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `JEAN_NO_TOKEN` | `0` | Default: `0`. |
| `JEAN_ALLOW_UNSAFE_NO_TOKEN` | `0` | Default: `0`. |
| `JEAN_ALLOW_NATIVE_OPEN` | `0` | Default: `0`. |
| `JEAN_ALLOWED_ORIGINS` | ``(empty)`` | Optional configuration value. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
