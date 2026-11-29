# Classicpress Without Database

A lightweight, stable, instantly familiar free open-source content management system, based on WordPress without the block editor (Gutenberg).

- **Documentation**: https://www.classicpress.net/
- **Category**: `cms`
- **Tags**: cms, blog, content, management

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir classicpress-without-database && cd classicpress-without-database
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/classicpress-without-database/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/classicpress-without-database/.env.example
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
   ./scripts/setup.sh classicpress-without-database
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 classicpress-without-database
   ```

2. **Start the service:**
   ```bash
   cd classicpress-without-database
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `classicpress` | `classicpress/classicpress:2.7.4-php8.5-apache` | `127.0.0.1:80:80` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
