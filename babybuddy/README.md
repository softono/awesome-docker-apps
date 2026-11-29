# Babybuddy

It helps parents track their baby's daily activities, growth, and health with ease.

- **Documentation**: https://docs.baby-buddy.net
- **Category**: `productivity`
- **Tags**: baby, parents, health, growth, activities

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir babybuddy && cd babybuddy
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/babybuddy/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/babybuddy/.env.example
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
| `babybuddy` | `lscr.io/linuxserver/babybuddy:2.11.0` | `127.0.0.1:8000:8000` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
