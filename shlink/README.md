# Shlink

The definitive self-hosted URL shortener

- **Documentation**: https://shlink.io/
- **Category**: `productivity`
- **Tags**: links, shortener, sharing, url, short, link, sharing

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh shlink
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 shlink
   ```

2. **Start the service:**
   ```bash
   cd shlink
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `shlink` | `shlinkio/shlink:5.1.8` | `127.0.0.1:8080:8080` |
| `shlink-web` | `shlinkio/shlink-web-client:4.9.0` | `-` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `SERVICE_FQDN_SHLINK` | `localhost` | Domain/hostname for the service. |
| `SERVICE_BASE64_SHLINKAPIKEY` | `generate_random_key:base64\|32` | Auto-generated 32-byte base64 secret. |
| `SERVICE_URL_SHLINK` | `http://127.0.0.1:8080` | Public/local URL for the service. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
