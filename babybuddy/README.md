# Babybuddy

It helps parents track their baby's daily activities, growth, and health with ease.

- **Documentation**: https://docs.baby-buddy.net
- **Category**: `productivity`
- **Tags**: baby, parents, health, growth, activities

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir babybuddy && cd babybuddy
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/babybuddy/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/babybuddy/.env.example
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
   ./scripts/setup.sh babybuddy
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 babybuddy
   ```

2. **Start the service:**
   ```bash
   cd babybuddy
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
