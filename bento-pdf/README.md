# Bento Pdf

Process PDFs entirely in your browser. No uploads. No servers. Complete privacy.

- **Documentation**: https://bentopdf.com/docs
- **Category**: `productivity`
- **Tags**: pdf, manipulation, web, tool

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh bento-pdf
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 bento-pdf
   ```

2. **Start the service:**
   ```bash
   cd bento-pdf
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `bento-pdf` | `ghcr.io/alam00000/bentopdf:v2.8.11` | `127.0.0.1:8080:8080` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
