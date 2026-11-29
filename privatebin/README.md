# Privatebin

PrivateBin is a minimalist, open source online pastebin where the server has zero knowledge of pasted data.

- **Documentation**: https://github.com/PrivateBin/PrivateBin/blob/master/doc/README.md
- **Category**: `security`
- **Tags**: text, sharing

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh privatebin
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 privatebin
   ```

2. **Start the service:**
   ```bash
   cd privatebin
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `privatebin` | `privatebin/nginx-fpm-alpine:2.1.1` | `127.0.0.1:8080:8080` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
