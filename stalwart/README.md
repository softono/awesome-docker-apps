# Stalwart

Modern mail server platform

- **Documentation**: https://stalw.art/docs/
- **Category**: `Mail`
- **Tags**: mail,smtp,imap,pop3,jmap,email,sieve,messaging

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir stalwart && cd stalwart
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/stalwart/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/stalwart/.env.example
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
   ./scripts/setup.sh stalwart
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 stalwart
   ```

2. **Start the service:**
   ```bash
   cd stalwart
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `stalwart` | `stalwartlabs/stalwart:v1.1.0` | `25:25, 465:465, 587:587, 993:993, 995:995, 143:143, 110:110, 4190:4190` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
