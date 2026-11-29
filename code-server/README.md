# Code Server

Code-Server is a web-based code editor that enables remote coding and collaboration from any device, anywhere.

- **Documentation**: https://coder.com/docs/code-server/latest
- **Category**: `devtools`
- **Tags**: code, editor, remote, collaboration

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir code-server && cd code-server
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/code-server/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/code-server/.env.example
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
   ./scripts/setup.sh code-server
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 code-server
   ```

2. **Start the service:**
   ```bash
   cd code-server
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `code-server` | `lscr.io/linuxserver/code-server:4.145.2` | `127.0.0.1:8443:8443` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
