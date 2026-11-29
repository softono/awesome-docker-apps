# Drizzle Gateway

Free self-hosted Drizzle Studio on steroids

- **Documentation**: https://gateway.drizzle.team/
- **Category**: `devtools`
- **Tags**: drizzle,gateway,self-hosted,open-source,low-code

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh drizzle-gateway
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 drizzle-gateway
   ```

2. **Start the service:**
   ```bash
   cd drizzle-gateway
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `drizzle-gateway` | `ghcr.io/drizzle-team/gateway:1.7.0` | `127.0.0.1:4983:4983` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
