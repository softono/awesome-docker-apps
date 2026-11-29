# Next Image Transformation

Drop-in replacement for Vercel's Nextjs image optimization service.

- **Documentation**: https://github.com/coollabsio/next-image-transformation
- **Category**: `media`
- **Tags**: nextjs,image,transformation,service

## Getting Started

### Method 1: Deploy a Single App (Using `curl`)

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir next-image-transformation && cd next-image-transformation
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/next-image-transformation/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/next-image-transformation/.env.example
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
   ./scripts/setup.sh next-image-transformation
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 next-image-transformation
   ```

2. **Start the service:**
   ```bash
   cd next-image-transformation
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
