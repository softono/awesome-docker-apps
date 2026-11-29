# Pairdrop

Pairdrop is a self-hosted file sharing and collaboration platform, offering secure file sharing and collaboration capabilities for efficient teamwork.

- **Documentation**: https://pairdrop.net/
- **Category**: `productivity`
- **Tags**: file, sharing, collaboration, teamwork

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh pairdrop
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 pairdrop
   ```

2. **Start the service:**
   ```bash
   cd pairdrop
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `pairdrop` | `lscr.io/linuxserver/pairdrop:1.11.2` | `127.0.0.1:3000:3000` |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
