# Nexus

Open source Universal Repository Manager (x86_64 version, official), default credentials: admin/admin123

- **Documentation**: https://help.sonatype.com/en/sonatype-nexus-repository.html
- **Category**: `devtools`
- **Tags**: repository, manager, open source, docker, docker, registry, container

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir nexus && cd nexus
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/nexus/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/nexus/.env.example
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
   ./scripts/setup.sh nexus
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 nexus
   ```

2. **Start the service:**
   ```bash
   cd nexus
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `nexus` | `sonatype/nexus3:3.98.1` | `127.0.0.1:8081:8081` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `NEXUS_SECURITY_RANDOMPASSWORD` | `false` | Default: `false`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
