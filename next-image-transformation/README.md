# Next Image Transformation

Drop-in replacement for Vercel's Nextjs image optimization service.

- **Documentation**: https://github.com/coollabsio/next-image-transformation
- **Category**: `media`
- **Tags**: nextjs,image,transformation,service

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir next-image-transformation && cd next-image-transformation
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/next-image-transformation/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/next-image-transformation/.env.example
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
| `next-image-transformation` | `ghcr.io/coollabsio/next-image-transformation:0.0.3` | `127.0.0.1:3000:3000` |
| `imgproxy` | `darthsim/imgproxy:v3.31.4` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `ALLOWED_REMOTE_DOMAINS` | `*` | Default: `*`. |
| `IMGPROXY_URL` | `http://imgproxy:8080` | Default: `http://imgproxy:8080`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
