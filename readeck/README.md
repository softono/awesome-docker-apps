# Readeck

Simple web application that lets you save the precious readable content of web pages you like and want to keep forever.

- **Documentation**: https://readeck.org/en/docs/
- **Category**: `productivity`
- **Tags**: read-it-later,pocket-alternative,omnivore-alternative,instapaper-alternative

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir readeck && cd readeck
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/readeck/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/readeck/.env.example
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
   ./scripts/setup.sh readeck
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 readeck
   ```

2. **Start the service:**
   ```bash
   cd readeck
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `readeck` | `codeberg.org/readeck/readeck:0.23.5` | `127.0.0.1:8000:8000` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `READECK_USE_X_FORWARDED` | `true` | Default: `true`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
