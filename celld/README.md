# Celld

Self-hosted, distributed Durable Objects powered by Deno.

- **Documentation**: https://celld.dev/docs
- **Category**: `backend`
- **Tags**: deno, durable-objects, workers, sqlite, distributed, backend, serverless

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir celld && cd celld
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/celld/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/celld/.env.example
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
| `celld` | `ghcr.io/denoland/celld:${CELLD_VERSION:-v0.6.3}` | `127.0.0.1:8080:8080` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `CELLD_VERSION` | `v0.6.3` | Default: `v0.6.3`. |
| `CELLD_BUCKET` | ``(empty)`` | Required configuration value (set before starting). |
| `S3_ENDPOINT` | ``(empty)`` | Optional configuration value. |
| `AWS_REGION` | `us-east-1` | Default: `us-east-1`. |
| `AWS_ACCESS_KEY_ID` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_SECRET_ACCESS_KEY` | ``(empty)`` | Required configuration value (set before starting). |
| `AWS_SESSION_TOKEN` | ``(empty)`` | Optional configuration value. |
| `RUST_LOG` | `info` | Default: `info`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
