# Garage

Garage is an S3-compatible distributed object storage service designed for self-hosting.

- **Documentation**: https://garagehq.deuxfleurs.fr/documentation/
- **Category**: `storage`
- **Tags**: object, storage, server, s3, api, distributed

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir garage && cd garage
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/garage/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/garage/.env.example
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
| `garage` | `dxflrs/garage:v2.5.0` | `127.0.0.1:3900:3900` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_HEX_64_RPCSECRET` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |
| `SERVICE_USER_GARAGE` | `admin` | Default username. |
| `SERVICE_PASSWORD_64_GARAGE` | `generate_random_key:alnum\|64` | Auto-generated 64-character secret password/key. |
| `GARAGE_DEFAULT_BUCKET` | `default` | Default: `default`. |
| `RUST_LOG` | `garage=info` | Default: `garage=info`. |

## Included Files

- `garage.toml`

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
