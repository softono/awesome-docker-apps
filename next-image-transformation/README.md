# Next Image Transformation

Drop-in replacement for Vercel's Nextjs image optimization service.

- **Documentation**: https://github.com/coollabsio/next-image-transformation
- **Category**: `media`
- **Tags**: nextjs,image,transformation,service

## Getting Started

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
