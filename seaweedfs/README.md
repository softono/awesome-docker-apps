# Seaweedfs

SeaweedFS is a simple and highly scalable distributed file system. Compatible with S3, with an admin web interface.

- **Documentation**: https://github.com/seaweedfs/seaweedfs
- **Category**: `storage`
- **Tags**: object, storage, server, s3, api

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir seaweedfs && cd seaweedfs
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/seaweedfs/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/seaweedfs/.env.example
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
| `seaweedfs-master` | `chrislusf/seaweedfs:4.53` | `127.0.0.1:8333:8333` |
| `seaweedfs-admin` | `chrislusf/seaweedfs:4.53` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_USER_S3` | `admin` | Default username. |
| `SERVICE_PASSWORD_S3` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SERVICE_USER_ADMIN` | `admin` | Default username. |
| `SERVICE_PASSWORD_ADMIN` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |
| `SEAWEED_USER_ADMIN` | ``(empty)`` | Required configuration value (set before starting). |
| `SEAWEED_PASSWORD_ADMIN` | ``(empty)`` | Required configuration value (set before starting). |

## Included Files

- `base-config.json`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
