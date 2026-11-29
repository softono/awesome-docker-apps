# Filebrowser

FileBrowser is a web-based file manager and file explorer with a user-friendly interface.

- **Documentation**: https://filebrowser.org
- **Category**: `storage`
- **Tags**: file-management, storage-access, data-organization, file-utilization, administration-tool

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir filebrowser && cd filebrowser
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/filebrowser/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/filebrowser/.env.example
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
   ./scripts/setup.sh filebrowser
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 filebrowser
   ```

2. **Start the service:**
   ```bash
   cd filebrowser
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `filebrowser` | `filebrowser/filebrowser:v2.63.23` | `127.0.0.1:80:80` |

## Included Files

- `database.db`
- `filebrowser.json`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
