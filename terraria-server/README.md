# Terraria Server

Docker multi-arch Image for Terraria Server.

- **Documentation**: https://github.com/hexlo/terraria-server-docker
- **Category**: `games`
- **Tags**: terraria

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir terraria-server && cd terraria-server
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/terraria-server/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/terraria-server/.env.example
   ```

2. **Configure `.env`:**

   **Option A: Automated (Recommended)** — Download and run the setup script to create `.env` and automatically generate secure random values for any `generate_random_key:<type>|<length>` placeholders (`alnum`, `hex`, or `base64`):

   **Linux / macOS / Git Bash:**
   ```bash
   curl -fsSL -o setup.sh https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.sh
   chmod +x setup.sh
   ./setup.sh
   ```

   **Windows (PowerShell):**
   ```powershell
   curl.exe -fsSL -o setup.ps1 https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.ps1
   .\setup.ps1
   ```

   **Option B: Manual** — Copy `.env.example` to `.env` and replace any `generate_random_key:<type>|<length>` placeholders manually (for example using `openssl rand -hex 16`):
   ```bash
   cp .env.example .env
   ```

   Open `.env` and customize any domains, ports, or credentials as needed.

3. **Start the service:**
   ```bash
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `terraria-server` | `hexlo/terraria-server-docker:1.4.5.8` | `7777:7777` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `WORLDPATH` | `/root/.local/share/Terraria/Worlds` | Default: `/root/.local/share/Terraria/Worlds`. |
| `AUTOCREATE` | `2` | Default: `2`. |
| `WORLD` | `world1.wld` | Default: `world1.wld`. |
| `DIFFICULTY` | `1` | Default: `1`. |
| `MAXPLAYERS` | `8` | Default: `8`. |
| `SERVICE_PASSWORD_TERRARIA` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `MOTD` | `Welcome to the server!` | Default: `Welcome to the server!`. |
| `LANGUAGE` | `en/US` | Default: `en/US`. |
| `SECURE` | `1` | Default: `1`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
