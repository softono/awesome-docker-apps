# Slash

An open source, self-hosted links shortener and sharing platform.

- **Documentation**: https://github.com/yourselfhosted/slash
- **Category**: `productivity`
- **Tags**: links, shortener, sharing, url, short, link, sharing

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh slash
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 slash
   ```

2. **Start the service:**
   ```bash
   cd slash
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `slash` | `yourselfhosted/slash:0.5.3` | `127.0.0.1:5231:5231` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
