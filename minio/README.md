# Minio

MinIO is a high performance object storage server compatible with Amazon S3 APIs.

- **Documentation**: https://min.io/docs/minio/container/index.html
- **Category**: `storage`
- **Tags**: object, storage, server, s3, api

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir minio && cd minio
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/minio/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/minio/.env.example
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
   ./scripts/setup.sh minio
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 minio
   ```

2. **Start the service:**
   ```bash
   cd minio
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `minio` | `pgsty/silo:RELEASE.2026-10-15T00-00-00Z` | `-` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
