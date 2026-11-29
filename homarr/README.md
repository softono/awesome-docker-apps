# Homarr

Homarr is a self-hosted homepage for your services.

- **Documentation**: https://homarr.dev
- **Category**: `productivity`
- **Tags**: homarr,self-hosted,homepage

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh homarr
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 homarr
   ```

2. **Start the service:**
   ```bash
   cd homarr
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `homarr` | `ghcr.io/homarr-labs/homarr:v2.13.1` | `127.0.0.1:7575:7575` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_URL_HOMARR` | `http://127.0.0.1:7575` | Public/local URL for the service. |
| `SERVICE_HEX_64_HOMARR` | `generate_random_key:hex\|64` | Auto-generated 64-character hex key. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
